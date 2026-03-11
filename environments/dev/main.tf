################################################################################
# Data Sources
################################################################################

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


################################################################################
# Networking
################################################################################

module "vpc" {
  source = "../../modules/networking/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
  single_nat_gateway   = var.single_nat_gateway
  tags                 = local.common_tags
}

################################################################################
# Security — IAM
################################################################################

module "ec2_iam_role" {
  source = "../../modules/security/iam"

  project_name = var.project_name
  environment  = var.environment
  role_name    = "ec2-app"

  trusted_services = ["ec2.amazonaws.com"]
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
  ]
  create_instance_profile = true
  tags                    = local.common_tags
}

################################################################################
# Compute — Bastion (Optional)
################################################################################

module "bastion" {
  source = "../../modules/compute/ec2"
  count  = var.enable_bastion ? 1 : 0

  project_name  = var.project_name
  environment   = var.environment
  name          = "bastion"
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.public_subnet_ids[0]
  ami_id        = data.aws_ami.amazon_linux.id
  instance_type = var.bastion_instance_type
  key_name      = var.key_name

  ingress_rules = [
    {
      description = "SSH access"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = var.bastion_allowed_cidrs
    }
  ]

  tags = local.common_tags
}

################################################################################
# Edge — ALB
################################################################################

module "alb" {
  source = "../../modules/edge/alb"

  project_name      = var.project_name
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  target_port       = var.app_port
  health_check_path = var.health_check_path

  enable_deletion_protection = var.enable_deletion_protection

  tags = local.common_tags
}

################################################################################
# Compute — App Security Group
################################################################################

module "app_sg" {
  source = "../../modules/compute/ec2"

  project_name  = var.project_name
  environment   = var.environment
  name          = "app"
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.private_subnet_ids[0]
  ami_id        = data.aws_ami.amazon_linux.id
  instance_type = var.app_instance_type
  key_name      = var.key_name

  iam_instance_profile = module.ec2_iam_role.instance_profile_name

  ingress_rules = [
    {
      description     = "HTTP from ALB"
      from_port       = var.app_port
      to_port         = var.app_port
      protocol        = "tcp"
      security_groups = [module.alb.alb_security_group_id]
    }
  ]

  tags = local.common_tags
}

################################################################################
# Compute — ASG
################################################################################

module "asg" {
  source = "../../modules/compute/asg"

  project_name       = var.project_name
  environment        = var.environment
  private_subnet_ids = module.vpc.private_subnet_ids

  ami_id                = data.aws_ami.amazon_linux.id
  instance_type         = var.app_instance_type
  key_name              = var.key_name
  app_security_group_id = module.app_sg.security_group_id
  iam_instance_profile  = module.ec2_iam_role.instance_profile_name

  target_group_arns    = [module.alb.target_group_arn]
  asg_desired_capacity = var.asg_desired_capacity
  asg_min_size         = var.asg_min_size
  asg_max_size         = var.asg_max_size

  tags = local.common_tags
}


################################################################################
# Data — RDS
################################################################################

module "rds" {
  source = "../../modules/data/rds"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.private_subnet_ids

  engine         = var.db_engine
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class
  port           = var.db_port

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  multi_az                   = var.db_multi_az
  allowed_security_group_ids = [module.app_sg.security_group_id]

  backup_retention_period = var.db_backup_retention_period
  skip_final_snapshot     = var.db_skip_final_snapshot
  deletion_protection     = var.db_deletion_protection

  tags = local.common_tags
}

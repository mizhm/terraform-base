# Terraform AWS Infrastructure

Modular Terraform project structure following AWS best practices with reusable modules and environment separation.

## Directory Structure

```
terraform-base/
├── modules/
│   ├── networking/
│   │   └── vpc/                     # VPC, Subnets, NAT Gateway, IGW, Route Tables
│   ├── compute/
│   │   ├── ec2/                     # EC2 Instance, Security Group
│   │   └── asg/                     # Launch Template, Auto Scaling Group
│   ├── edge/
│   │   ├── alb/                     # Application Load Balancer, Target Group, Listener
│   │   └── cloudfront/              # CloudFront Distribution, Origin Access Control
│   ├── data/
│   │   ├── rds/                     # RDS Instance, DB Subnet Group
│   │   └── s3/                      # S3 Bucket, Versioning, Encryption, Lifecycle
│   ├── security/
│   │   └── iam/                     # IAM Role, Instance Profile, Policies
│   ├── observability/
│   │   └── cloudwatch/              # Log Groups, Metric Alarms, Dashboards
│   ├── messaging/
│   │   ├── sns/                     # SNS Topic, Subscriptions
│   │   └── sqs/                     # SQS Queue, Dead Letter Queue
│   └── devops/                      # CI/CD, Pipelines (placeholder)
│
├── environments/
│   ├── dev/                         # Development environment
│   └── prod/                        # Production environment
│
├── Makefile
├── .gitignore
└── README.md
```

## Getting Started

### 1. Configure Environment Variables

Edit `terraform.tfvars` in the target environment:

```bash
vim environments/dev/terraform.tfvars
vim environments/prod/terraform.tfvars
```

> **Important:** Update `db_password`, `key_name`, and `bastion_allowed_cidrs` before deploying.

### 2. Initialize and Deploy

```bash
# Development
make init-dev
make plan-dev
make apply-dev

# Production
make init-prod
make plan-prod
make apply-prod
```

### 3. Available Commands

```bash
make help
```

## Modules

| Module                     | Description             | Key Resources                                       |
| -------------------------- | ----------------------- | --------------------------------------------------- |
| `networking/vpc`           | Networking layer        | VPC, Public/Private Subnets, IGW, NAT, Route Tables |
| `compute/ec2`              | Standalone EC2 instance | EC2 Instance, Security Group                        |
| `compute/asg`              | Auto Scaling            | Launch Template, Auto Scaling Group                 |
| `edge/alb`                 | Load Balancer           | ALB, Target Group, Listener, Security Group         |
| `edge/cloudfront`          | CDN                     | CloudFront Distribution, OAC, Cache Behaviors       |
| `data/rds`                 | Relational database     | RDS Instance, DB Subnet Group, Security Group       |
| `data/s3`                  | Object storage          | S3 Bucket, Versioning, Encryption, Lifecycle Rules  |
| `security/iam`             | Identity and access     | IAM Role, Instance Profile, Policy Attachments      |
| `observability/cloudwatch` | Monitoring and logging  | Log Groups, Metric Alarms, Dashboards               |
| `messaging/sns`            | Pub/Sub notifications   | SNS Topic, Subscriptions, Topic Policy              |
| `messaging/sqs`            | Message queue           | SQS Queue, Dead Letter Queue, Queue Policy          |
| `devops/`                  | DevOps (placeholder)    | CI/CD, Pipelines                                    |

## Remote State (Optional)

Uncomment `backend.tf` in each environment directory and create the required backend resources:

```bash
# Create S3 bucket for state storage
aws s3api create-bucket \
  --bucket myproject-terraform-state \
  --region ap-southeast-1 \
  --create-bucket-configuration LocationConstraint=ap-southeast-1

# Create DynamoDB table for state locking
aws dynamodb create-table \
  --table-name terraform-state-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST
```

## Environment Comparison

| Setting                 | Dev                  | Prod                       |
| ----------------------- | -------------------- | -------------------------- |
| VPC CIDR                | `10.0.0.0/16`        | `10.1.0.0/16`              |
| Availability Zones      | 2                    | 3                          |
| NAT Gateway             | Single (cost saving) | Per-AZ (high availability) |
| Instance Type           | `t3.micro`           | `t3.small`                 |
| ASG min / desired / max | 1 / 1 / 2            | 2 / 2 / 6                  |
| RDS Multi-AZ            | No                   | Yes                        |
| Deletion Protection     | No                   | Yes                        |
| Backup Retention        | 7 days               | 30 days                    |

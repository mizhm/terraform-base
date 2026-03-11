# ==============================================================================
# Remote State Configuration
# ==============================================================================
# Uncomment and configure the backend block below to store state in S3.
# You must create the S3 bucket and DynamoDB table BEFORE running terraform init.
#
# Example to create backend resources:
#   aws s3api create-bucket --bucket <bucket-name> --region <region> \
#     --create-bucket-configuration LocationConstraint=<region>
#   aws dynamodb create-table --table-name <table-name> \
#     --attribute-definitions AttributeName=LockID,AttributeType=S \
#     --key-schema AttributeName=LockID,KeyType=HASH \
#     --billing-mode PAY_PER_REQUEST
# ==============================================================================

# terraform {
#   backend "s3" {
#     bucket         = "myproject-terraform-state"
#     key            = "dev/terraform.tfstate"
#     region         = "ap-southeast-1"
#     dynamodb_table = "terraform-state-lock"
#     encrypt        = true
#   }
# }

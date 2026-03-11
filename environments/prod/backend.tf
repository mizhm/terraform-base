# ==============================================================================
# Remote State Configuration
# ==============================================================================
# Uncomment and configure the backend block below to store state in S3.
# You must create the S3 bucket and DynamoDB table BEFORE running terraform init.
# ==============================================================================

# terraform {
#   backend "s3" {
#     bucket         = "myproject-terraform-state"
#     key            = "prod/terraform.tfstate"
#     region         = "ap-southeast-1"
#     dynamodb_table = "terraform-state-lock"
#     encrypt        = true
#   }
# }

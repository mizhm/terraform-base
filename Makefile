.PHONY: help init-dev init-prod plan-dev plan-prod apply-dev apply-prod destroy-dev destroy-prod fmt validate

# ==============================================================================
# Help
# ==============================================================================

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# ==============================================================================
# Development Environment
# ==============================================================================

init-dev: ## Initialize Terraform for dev environment
	cd environments/dev && terraform init

plan-dev: ## Preview changes for dev environment
	cd environments/dev && terraform plan

apply-dev: ## Apply changes to dev environment
	cd environments/dev && terraform apply

destroy-dev: ## Destroy dev environment (use with caution!)
	cd environments/dev && terraform destroy

# ==============================================================================
# Production Environment
# ==============================================================================

init-prod: ## Initialize Terraform for prod environment
	cd environments/prod && terraform init

plan-prod: ## Preview changes for prod environment
	cd environments/prod && terraform plan

apply-prod: ## Apply changes to prod environment (requires approval)
	cd environments/prod && terraform apply

destroy-prod: ## Destroy prod environment (DANGER!)
	cd environments/prod && terraform destroy

# ==============================================================================
# Utilities
# ==============================================================================

fmt: ## Format all Terraform files
	terraform fmt -recursive

validate: ## Validate Terraform configuration (run after init)
	@echo "=== Validating dev ==="
	cd environments/dev && terraform validate
	@echo "=== Validating prod ==="
	cd environments/prod && terraform validate

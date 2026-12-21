# =============================================================================
# STEP 3 · providers.tf · how Terraform connects to AWS
provider "aws" {
  region = var.region
  default_tags {
    tags = local.common_tags
  }
}


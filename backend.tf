# =============================================================================
# STEP 11 · backend.tf · keep Terraform's state in S3 instead of on the workstation


terraform {
  backend "s3" {
    bucket       = "assessment-1-tfstate-12504988575"  # Replace with your actual 12-digit Account ID!
    key          = "a1-practice/dev/terraform.tfstate" # Path inside the S3 bucket
    region       = "eu-north-1"                        # Region where you created the state bucket
    encrypt      = true                                # Encrypts state file at rest in S3
    use_lockfile = true                                # S3 native state locking (.tflock file)
  }
}


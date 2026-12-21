# =============================================================================
# STEP 11 · backend.tf · keep Terraform's state in S3 instead of on the workstation
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# A backend can't use var. or local.: type every value in directly.
# Use a NEW key, so the practice state never overwrites your original project's.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

terraform {
  backend "s3" {
    bucket       = ""   # your state bucket (made by hand, not by this code)
    key          = ""   # the state file's path in the bucket, e.g. "<project>/dev/terraform.tfstate"
    region       = ""   # the state bucket's region
    encrypt      = ""   # true or false
    use_lockfile = ""   # true or false: stops two runs at once
  }
}

==== AND DELETE THIS LINE ==== */

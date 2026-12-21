# =============================================================================
# STEP 3 · locals.tf · values computed once and reused everywhere
# =============================================================================


locals {
  name_prefix = "${var.project}-${var.environment}" # ${...} inserts an input value into text, givinga1-practice-dev

  azs = slice(data.aws_availability_zones.available.names, 0, 3) # the first 3 zone names from the AZ lookup

  common_tags = {
    Project     = var.project     # an input
    Environment = var.environment # an input
    ManagedBy   = "Terraform"     # a fixed word
  }
}



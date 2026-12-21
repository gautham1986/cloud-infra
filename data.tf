# =============================================================================
# STEP 3 · data.tf · lookups of things that already exist in AWS


# Who am I logged in as? Needs no arguments.
data "aws_caller_identity" "current" {}

# Which Availability Zones does this region have?
data "aws_availability_zones" "available" {
  state = "available" # only zones in this state
}

# =============================================================================
# STEP 4b — terraform.tfvars
# The actual values for the variables declared in variables.tf.


# Defaults from variables.tf
bootstrap_with_user_data = true
acm_certificate_arn      = ""

# Sample values (no default in variables.tf)
region                = "eu-north-1"
project               = "a1-practice"
environment           = "dev"
vpc_cidr              = "10.0.0.0/16"
frontend_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
backend_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
database_subnet_cidrs = ["10.0.21.0/24", "10.0.22.0/24", "10.0.23.0/24"]
instance_type         = "t3.micro"
github_repo           = "gautham1986/cloud-app"
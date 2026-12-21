# =============================================================================
# STEP 3 · outputs.tf · values printed after every apply
# =============================================================================


# ---------- Step 3 ----------
output "account_id" {
  description = "The AWS account Terraform is using"          # one line: what this value is
  value       = "data.aws_caller_identity.current.account_id" # the account ID from the caller identity lookup
}

output "caller_arn" {
  description = "The identity Terraform is logged in as"
  value       = "data.aws_caller_identity.current.arn" # the ARN from the caller identity lookup
}

# ---------- Step 7 ----------
output "site_bucket" {
  description = ""
  value       = "" # the site bucket's name
}

# ---------- Step 8 ----------
output "instance_ids" {
  description = ""
  value       = "" # the ID of every nginx instance, as a list
}

# ---------- Step 9 ----------
output "certificate_arn" {
  description = ""
  value       = "" # the certificate the HTTPS listener uses (a computed value)
}

# ---------- Step 10 ----------
output "alb_dns_name" {
  description = ""
  value       = "" # the load balancer's DNS name
}

output "alb_url" {
  description = ""
  value       = "" # "https://" followed by the DNS name
}


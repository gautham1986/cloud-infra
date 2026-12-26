# =============================================================================
# STEP 3 · outputs.tf · values printed after every apply
# =============================================================================


# ---------- Step 3 ----------
output "account_id" {
  description = "The AWS account Terraform is using"        # one line: what this value is
  value       = data.aws_caller_identity.current.account_id # the account ID from the caller identity lookup
}

output "caller_arn" {
  description = "The identity Terraform is logged in as"
  value       = data.aws_caller_identity.current.arn # the ARN from the caller identity lookup
}

# ---------- Step 7 ----------
output "site_bucket" {
  description = "S3 bucket holding the website"
  value       = aws_s3_bucket.site.bucket # the site bucket's name
}

# ---------- Step 8 ----------
/*output "instance_ids" {
  description = "IDs of the nginx instances"
  value       = aws_instance.app[*].id # the ID of every nginx instance, as a list
}
*/
# ---------- Step 9 ----------
output "certificate_arn" {
  description = "The certificate the HTTPS listener uses"
  value       = local.certificate_arn # the certificate the HTTPS listener uses (a computed value)
}

# ---------- Step 10 ----------
output "alb_dns_name" {
  description = "DNS name of the load balancer"
  value       = aws_lb.main.dns_name # the load balancer's DNS name
}

output "alb_url" {
  description = "URL to open the site over HTTPS"
  value       = "https://${aws_lb.main.dns_name}" # "https://" followed by the DNS name
}

output "github_role_arn" {
  value = aws_iam_role.github.arn
}

output "artifacts_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}


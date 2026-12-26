# =============================================================================
# STEP 2 · variables.tf · the inputs this project accepts



variable "region" {
  description = "the AWS region to use" # one line: what this input is for
  type        = string                  # a single word of text
}

variable "project" {
  description = "a1-practice" # used in every resource name and tag
  type        = string
}

variable "environment" {
  description = "dev" # e.g. dev or prod
  type        = string
}

variable "vpc_cidr" {
  description = "the whole VPC's address range" # the whole VPC's address range
  type        = string
}

variable "frontend_subnet_cidrs" {
  description = "public subnets, one per AZ" # public subnets, one per AZ
  type        = list(string)                 # several pieces of text
}

variable "backend_subnet_cidrs" {
  description = "private subnets for nginx, one per AZ" # private subnets for nginx, one per AZ
  type        = list(string)
}

variable "database_subnet_cidrs" {
  description = "isolated subnets, one per AZ" # isolated subnets, one per AZ
  type        = list(string)
}

variable "instance_type" {
  description = "size of the nginx servers" # size of the nginx servers
  type        = string
}

variable "bootstrap_with_user_data" {
  description = "user-data installation done in ci/cd pipeline" # true = the boot script installs nginx; false = Ansible does
  type        = bool                                            # true or false
  default     = true                                            # the value used when terraform.tfvars doesn't set one
}

variable "acm_certificate_arn" {
  description = "a real certificate's ARN; empty means self-signed" # a real certificate's ARN; empty means self-signed
  type        = string
  default     = "" # empty text, so the self-signed certificate is used
}

variable "github_repo" {
  description = "GitHub repo allowed to deploy, as owner/name"
  type        = string
}


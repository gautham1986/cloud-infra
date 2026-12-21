

terraform {
  required_version = ">= 1.10.0" # 

  required_providers {
    aws = {
      source  = "hashicorp/aws" # where to download it from: "namespace/name"
      version = "~> 6.0"        # which releases are allowed: "~> MAJOR.0" style
    }
    tls = {
      source  = "hashicorp/tls" # the TLS provider (it makes the certificate in Step 9)
      version = "~> 4.0"        # "~> MAJOR.0" style
    }
  }
}



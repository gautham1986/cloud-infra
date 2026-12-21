# =============================================================================
# STEP 9 · tls.tf · a self-signed HTTPS certificate, imported into ACM
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# Build the self-signed certificate only when no real one is given
locals {
  use_self_signed = ""   # true when the certificate ARN input is empty text
}

# ---------- 1. A private key ----------
resource "tls_private_key" "alb" {
  count     = ""   # 1 when self-signed, otherwise 0
  algorithm = ""   # RSA
  rsa_bits  = ""   # key size
}

# ---------- 2. A certificate signed by that key ----------
resource "tls_self_signed_cert" "alb" {
  count           = ""   # 1 when self-signed, otherwise 0
  private_key_pem = ""   # the key's PEM text: copy [0]

  subject {
    common_name  = ""   # the name the certificate claims: "<name prefix>.internal"
    organization = ""   # an input
  }

  validity_period_hours = ""   # one year, in hours

  allowed_uses = []   # what the key may be used for: a web server's three uses
}

# ---------- 3. Import it into ACM so the load balancer can use it ----------
resource "aws_acm_certificate" "self_signed" {
  count            = ""   # 1 when self-signed, otherwise 0
  private_key      = ""   # the key's PEM text
  certificate_body = ""   # the certificate's PEM text

  tags = {
    Name = ""   # "<name prefix>-self-signed"
  }

  lifecycle {
    create_before_destroy = ""   # true or false
  }
}

# ---------- The one value the HTTPS listener will use ----------
locals {
  certificate_arn = ""   # the imported certificate's ARN when self-signed, otherwise the input
}

==== AND DELETE THIS LINE ==== */

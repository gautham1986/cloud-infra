# =============================================================================
# STEP 9 · tls.tf · a self-signed HTTPS certificate, imported into ACM


# Build the self-signed certificate only when no real one is given
locals {
  use_self_signed = var.acm_certificate_arn == "" # true when the certificate ARN input is empty text
}

# ---------- 1. A private key ----------
resource "tls_private_key" "alb" {
  count     = local.use_self_signed ? 1 : 0 # 1 when self-signed, otherwise 0
  algorithm = "RSA"                         # RSA
  rsa_bits  = 2048                          # key size
}

# ---------- 2. A certificate signed by that key ----------
resource "tls_self_signed_cert" "alb" {
  count           = local.use_self_signed ? 1 : 0          # 1 when self-signed, otherwise 0
  private_key_pem = tls_private_key.alb[0].private_key_pem # the key's PEM text: copy [0]

  subject {
    common_name  = "${local.name_prefix}.internal" # the name the certificate claims: "<name prefix>.internal"
    organization = var.project                     # an input
  }

  validity_period_hours = 8760 # one year, in hours

  allowed_uses = ["key_encipherment", "digital_signature", "server_auth"] # what the key may be used for: a web server's three uses
}

# ---------- 3. Import it into ACM so the load balancer can use it ----------
resource "aws_acm_certificate" "self_signed" {
  count            = local.use_self_signed ? 1 : 0          # 1 when self-signed, otherwise 0
  private_key      = tls_private_key.alb[0].private_key_pem # the key's PEM text
  certificate_body = tls_self_signed_cert.alb[0].cert_pem
  # the certificate's PEM text

  tags = {
    Name = "${local.name_prefix}-self-signed" # "<name prefix>-self-signed"
  }

  lifecycle {
    create_before_destroy = true # true or false
  }
}

# ---------- The one value the HTTPS listener will use ----------
locals {
  certificate_arn = local.use_self_signed ? aws_acm_certificate.self_signed[0].arn : var.acm_certificate_arn # the imported certificate's ARN when self-signed, otherwise the input
}



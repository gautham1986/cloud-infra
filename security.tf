# =============================================================================
# STEP 6 · security.tf · firewalls for the load balancer and the servers
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# Each rule uses EITHER cidr_ipv4 (an address range) OR
# referenced_security_group_id (another group), never both.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ================= Load balancer security group =================
resource "aws_security_group" "alb" {
  name        = ""   # "<name prefix>-alb-sg"
  description = ""   # what this group allows
  vpc_id      = ""   # the VPC's id

  tags = {
    Name = ""   # same as name
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = ""   # the group this rule belongs to
  description       = ""
  cidr_ipv4         = ""   # from anywhere
  ip_protocol       = ""   # tcp
  from_port         = ""   # HTTP's port
  to_port           = ""   # same as from_port
}

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = ""
  description       = ""
  cidr_ipv4         = ""   # from anywhere
  ip_protocol       = ""
  from_port         = ""   # HTTPS's port
  to_port           = ""
}

resource "aws_vpc_security_group_egress_rule" "alb_to_app" {
  security_group_id            = ""   # the load balancer's group
  description                  = ""
  referenced_security_group_id = ""   # the app group: traffic may go only there
  ip_protocol                  = ""
  from_port                    = ""   # the port nginx listens on
  to_port                      = ""
}

# ================= App (nginx) security group =================
resource "aws_security_group" "app" {
  name        = ""   # "<name prefix>-app-sg"
  description = ""
  vpc_id      = ""

  tags = {
    Name = ""
  }
}

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = ""   # the app group
  description                  = ""
  referenced_security_group_id = ""   # only the load balancer's group may come in
  ip_protocol                  = ""
  from_port                    = ""
  to_port                      = ""
}

resource "aws_vpc_security_group_egress_rule" "app_https" {
  security_group_id = ""
  description       = ""   # what the servers reach on this port
  cidr_ipv4         = ""   # anywhere
  ip_protocol       = ""
  from_port         = ""   # HTTPS's port
  to_port           = ""
}

resource "aws_vpc_security_group_egress_rule" "app_http" {
  security_group_id = ""
  description       = ""
  cidr_ipv4         = ""   # anywhere
  ip_protocol       = ""
  from_port         = ""   # HTTP's port
  to_port           = ""
}

==== AND DELETE THIS LINE ==== */

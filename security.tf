# =============================================================================
# STEP 6 · security.tf · firewalls for the load balancer and the servers


# ================= Load balancer security group =================
resource "aws_security_group" "alb" {
  name        = "${local.name_prefix}-alb-sg"           # "<name prefix>-alb-sg"
  description = "ALB: HTTP and HTTPS from the internet" # what this group allows
  vpc_id      = aws_vpc.main.id                         # the VPC's id

  tags = {
    Name = "${local.name_prefix}-alb-sg" # 
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id # the group this rule belongs to
  description       = "HTTP from anywhere"
  cidr_ipv4         = "0.0.0.0/0" # from anywhere
  ip_protocol       = "tcp"       # tcp
  from_port         = 80          # HTTP's port
  to_port           = 80          # same as from_port
}

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = aws_security_group.alb.id
  description       = "HTTPS from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "alb_to_app" {
  security_group_id            = aws_security_group.alb.id # the load balancer's group
  description                  = "The ALB may only talk to nginx"
  referenced_security_group_id = aws_security_group.app.id # the app group: traffic may go only there
  ip_protocol                  = "tcp"
  from_port                    = 80 # the port nginx listens on
  to_port                      = 80
}

# ================= App (nginx) security group =================
resource "aws_security_group" "app" {
  name        = "${local.name_prefix}-app-sg"      # "<name prefix>-app-sg"
  description = "App: HTTP from the load balancer" # what this group allows
  vpc_id      = aws_vpc.main.id                    # the VPC's id

  tags = {
    Name = "${local.name_prefix}-app-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app.id                              # the app group
  description                  = "nginx accepts only the ALB HTTP traffic with port 80" # what this rule allows
  referenced_security_group_id = aws_security_group.alb.id                              # only the load balancer's group may come in
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
}

resource "aws_vpc_security_group_egress_rule" "app_https" {
  security_group_id = aws_security_group.app.id
  description       = "HTTPS to anywhere" # what the servers reach on this port
  cidr_ipv4         = "0.0.0.0/0"         # anywhere
  ip_protocol       = "tcp"
  from_port         = 443 # HTTPS's port
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "app_http" {
  security_group_id = aws_security_group.app.id
  description       = "Ubuntu apt mirrors"
  cidr_ipv4         = "0.0.0.0/0" # anywhere
  ip_protocol       = "tcp"
  from_port         = 80 # HTTP's port
  to_port           = 80
}


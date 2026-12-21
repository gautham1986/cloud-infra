# =============================================================================
# STEP 10 · alb.tf · the load balancer: the only way into the site
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# COST: the load balancer bills by the hour beyond the free tier.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- The load balancer ----------
resource "aws_lb" "main" {
  name                       = ""   # "<name prefix>-alb" (32 characters at most)
  load_balancer_type         = ""   # the HTTP-level kind
  internal                   = ""   # false: reachable from the internet
  security_groups            = []   # the load balancer's security group
  subnets                    = []   # every frontend subnet id: the splat [*]
  drop_invalid_header_fields = ""   # true or false

  tags = {
    Name = ""
  }
}

# ---------- Target group: where traffic goes, and how health is checked ----------
resource "aws_lb_target_group" "app" {
  name                 = ""   # "<name prefix>-tg"
  port                 = ""   # the port nginx listens on
  protocol             = ""   # plain web traffic
  vpc_id               = ""   # the VPC's id
  target_type          = ""   # targets are EC2 instances
  deregistration_delay = ""   # seconds to let a leaving server finish its requests

  health_check {
    path                = ""   # the page to request
    matcher             = ""   # the status code that means healthy
    interval            = ""   # seconds between checks
    timeout             = ""   # seconds before a check fails
    healthy_threshold   = ""   # passes in a row to become healthy
    unhealthy_threshold = ""   # failures in a row to become unhealthy
  }

  tags = {
    Name = ""
  }
}

resource "aws_lb_target_group_attachment" "app" {
  count            = ""   # one per instance
  target_group_arn = ""   # the target group's ARN
  target_id        = ""   # this copy's instance id
  port             = ""   # the port nginx listens on
}

# ---------- Port 80: redirect everything to HTTPS ----------
resource "aws_lb_listener" "http" {
  load_balancer_arn = ""   # the load balancer's ARN
  port              = ""   # HTTP's port
  protocol          = ""   # HTTP

  default_action {
    type = ""   # send the browser somewhere else

    redirect {
      port        = ""   # HTTPS's port, as text
      protocol    = ""   # HTTPS
      status_code = ""   # a permanent redirect: HTTP_301
    }
  }
}

# ---------- Port 443: decrypt HTTPS, forward plain HTTP to nginx ----------
resource "aws_lb_listener" "https" {
  load_balancer_arn = ""   # the load balancer's ARN
  port              = ""   # HTTPS's port
  protocol          = ""   # HTTPS
  ssl_policy        = ""   # TLS 1.2 and 1.3 only: ELBSecurityPolicy-TLS13-1-2-2021-06
  certificate_arn   = ""   # the computed certificate value from tls.tf

  default_action {
    type             = ""   # pass the request on
    target_group_arn = ""   # the target group's ARN
  }
}

==== AND DELETE THIS LINE ==== */

# =============================================================================
# STEP 10 · alb.tf · the load balancer: the only way into the site


# ---------- The load balancer ----------
resource "aws_lb" "main" {
  name                       = "${local.name_prefix}-alb"  # "<name prefix>-alb" (32 characters at most)
  load_balancer_type         = "application"               # the HTTP-level kind
  internal                   = false                       # false: reachable from the internet
  security_groups            = [aws_security_group.alb.id] # the load balancer's security group
  subnets                    = aws_subnet.frontend[*].id   # every frontend subnet id: the splat [*]
  drop_invalid_header_fields = true                        # true or false

  tags = {
    Name = "${local.name_prefix}-alb"
  }
}

# ---------- Target group: where traffic goes, and how health is checked ----------
resource "aws_lb_target_group" "app" {
  name                 = "${local.name_prefix}-tg" # "<name prefix>-tg"
  port                 = "80"                      # the port nginx listens on
  protocol             = "HTTP"                    # plain web traffic
  vpc_id               = aws_vpc.main.id           # the VPC's id
  target_type          = "instance"                # targets are EC2 instances
  deregistration_delay = "30"                      # seconds to let a leaving server finish its requests

  health_check {
    path                = "/"   # the page to request
    matcher             = "200" # the status code that means healthy
    interval            = "15"  # seconds between checks
    timeout             = "5"   # seconds before a check fails
    healthy_threshold   = "2"   # passes in a row to become healthy
    unhealthy_threshold = "3"   # failures in a row to become unhealthy
  }

  tags = {
    Name = "${local.name_prefix}-tg"
  }
}

resource "aws_lb_target_group_attachment" "app" {
  count            = length(aws_instance.app)         # one per instance
  target_group_arn = aws_lb_target_group.app.arn      # the target group's ARN
  target_id        = aws_instance.app[count.index].id # this copy's instance id
  port             = "80"                             # the port nginx listens on
}

# ---------- Port 80: redirect everything to HTTPS ----------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn # the load balancer's ARN
  port              = "80"            # HTTP's port
  protocol          = "HTTP"          # HTTP

  default_action {
    type = "redirect" # send the browser somewhere else

    redirect {
      port        = "443"      # HTTPS's port, as text
      protocol    = "HTTPS"    # HTTPS
      status_code = "HTTP_301" # a permanent redirect: HTTP_301
    }
  }
}

# ---------- Port 443: decrypt HTTPS, forward plain HTTP to nginx ----------
resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn                        # the load balancer's ARN
  port              = "443"                                  # HTTPS's port
  protocol          = "HTTPS"                                # HTTPS
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"  # TLS 1.2 and 1.3 only: ELBSecurityPolicy-TLS13-1-2-2021-06
  certificate_arn   = aws_acm_certificate.self_signed[0].arn # the computed certificate value from tls.tf

  default_action {
    type             = "forward"                   # pass the request on
    target_group_arn = aws_lb_target_group.app.arn # the target group's ARN
  }
}

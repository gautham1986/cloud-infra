# ---------- Latest Ubuntu 24.04 image from Canonical ----------
data "aws_ami" "ubuntu" {
  most_recent = true             # true: take the newest match
  owners      = ["099720109477"] # Canonical's AWS account ID

  filter {
    name   = "name"                                                          # filter on the image's name
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"] # the Ubuntu 24.04 amd64 name pattern, ending in *
  }

  filter {
    name   = "virtualization-type" # filter on the virtualization type
    values = ["hvm"]               # hvm
  }
}

# ---------- Launch Template (Server Blueprint for ASG) ----------
resource "aws_launch_template" "app" {
  name_prefix   = "${local.name_prefix}-lt-"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  iam_instance_profile {
    name = aws_iam_instance_profile.app.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.app.id]
  }

  metadata_options {
    http_tokens = "required" # "required" turns on IMDSv2 only
  }

  block_device_mappings {
    device_name = "/dev/sda1"
    ebs {
      volume_type = "gp3"
      volume_size = 8
      encrypted   = true
    }
  }

  user_data = var.bootstrap_with_user_data ? base64encode(templatefile("${path.module}/scripts/user_data.sh.tftpl", {
    bucket = aws_s3_bucket.site.bucket
    region = var.region
  })) : null

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-nginx"
      Role = "nginx" # Ansible finds the servers by this tag
    })
  }

  lifecycle {
    create_before_destroy = true
    ignore_changes        = [image_id]
  }
}

# ---------- Auto Scaling Group (3 nginx servers across backend subnets) ----------
resource "aws_autoscaling_group" "app" {
  name                = "${local.name_prefix}-asg"
  min_size            = 2
  desired_capacity    = 3
  max_size            = 5
  vpc_zone_identifier = aws_subnet.backend[*].id
  target_group_arns   = [aws_lb_target_group.app.arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  instance_refresh {
    strategy = "Rolling"
  }

  depends_on = [
    aws_route_table_association.backend,
    aws_nat_gateway.main,
    aws_vpc_endpoint.s3
  ]
}

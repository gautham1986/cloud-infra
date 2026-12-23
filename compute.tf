# =============================================================================
# STEP 8 · compute.tf · three nginx servers, one per backend subnet


# ---------- Latest Ubuntu 24.04 image from Canonical ----------
data "aws_ami" "ubuntu" {
  most_recent = "true"           # true: take the newest match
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

# ---------- 3 nginx instances, one per backend subnet ----------
resource "aws_instance" "app" {
  count = length(aws_subnet.backend) # one per backend subnet

  ami                         = data.aws_ami.ubuntu.id             # the image ID from the lookup above
  instance_type               = var.instance_type                  # an input
  subnet_id                   = aws_subnet.backend[count.index].id # this copy's backend subnet id
  vpc_security_group_ids      = [aws_security_group.app.id]        # the app security group's id
  iam_instance_profile        = aws_iam_instance_profile.app.name  # the instance profile's NAME
  associate_public_ip_address = false                              # true or false: should it get a public IP?

  metadata_options {
    http_tokens = "required" # "required" turns on IMDSv2 only
  }

  root_block_device {
    volume_type = "gp3"  # the current general-purpose SSD type
    encrypted   = "true" # true or false
  }

  user_data = var.bootstrap_with_user_data ? templatefile("${path.module}/scripts/user_data.sh.tftpl", {
    bucket = aws_s3_bucket.site.bucket
    region = var.region
  }) : null
  # if the bootstrap input is true: templatefile() of the script with bucket and region; otherwise null
  user_data_replace_on_change = "true" # true: a changed script means new instances

  tags = {
    Name = "{local.name_prefix}-nginx-${local.azs[count.index]}" # "<name prefix>-nginx-<this copy's AZ>"
    Role = "nginx"                                               # nginx (Ansible finds the servers by this tag)
  }

  depends_on = [aws_route_table_association.backend, aws_nat_gateway.main, aws_vpc_endpoint.s3] # the backend route table links, the NAT gateway, the S3 endpoint

  lifecycle {
    ignore_changes = [ami] # the image: don't rebuild when a newer Ubuntu appears
  }
}



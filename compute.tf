# =============================================================================
# STEP 8 · compute.tf · three nginx servers, one per backend subnet
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# Fill in scripts/user_data.sh.tftpl in the same step.
# COST: the instances bill by the hour beyond the free tier.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- Latest Ubuntu 24.04 image from Canonical ----------
data "aws_ami" "ubuntu" {
  most_recent = ""   # true: take the newest match
  owners      = []   # Canonical's AWS account ID

  filter {
    name   = ""   # filter on the image's name
    values = []   # the Ubuntu 24.04 amd64 name pattern, ending in *
  }

  filter {
    name   = ""   # filter on the virtualization type
    values = []   # hvm
  }
}

# ---------- 3 nginx instances, one per backend subnet ----------
resource "aws_instance" "app" {
  count = ""   # one per backend subnet

  ami                         = ""   # the image ID from the lookup above
  instance_type               = ""   # an input
  subnet_id                   = ""   # this copy's backend subnet id
  vpc_security_group_ids      = []   # the app security group's id
  iam_instance_profile        = ""   # the instance profile's NAME
  associate_public_ip_address = ""   # true or false: should it get a public IP?

  metadata_options {
    http_tokens = ""   # "required" turns on IMDSv2 only
  }

  root_block_device {
    volume_type = ""   # the current general-purpose SSD type
    encrypted   = ""   # true or false
  }

  user_data                   = ""   # if the bootstrap input is true: templatefile() of the script with bucket and region; otherwise null
  user_data_replace_on_change = ""   # true: a changed script means new instances

  tags = {
    Name = ""   # "<name prefix>-nginx-<this copy's AZ>"
    Role = ""   # nginx (Ansible finds the servers by this tag)
  }

  depends_on = []   # the backend route table links, the NAT gateway, the S3 endpoint

  lifecycle {
    ignore_changes = []   # the image: don't rebuild when a newer Ubuntu appears
  }
}

==== AND DELETE THIS LINE ==== */

# =============================================================================
# STEP 5 · routing.tf · how each tier's traffic leaves the VPC
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# COST: the NAT gateway and its Elastic IP bill by the hour once applied.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- Elastic IP: the NAT gateway's public address ----------
resource "aws_eip" "nat" {
  domain = ""   # where the address is used: a VPC

  tags = {
    Name = ""   # "<name prefix>-nat-eip"
  }
}

# ---------- NAT gateway (in frontend subnet a) ----------
resource "aws_nat_gateway" "main" {
  allocation_id = ""   # the Elastic IP's id
  subnet_id     = ""   # the FIRST frontend subnet's id: copy [0]

  tags = {
    Name = ""   # "<name prefix>-nat"
  }

  depends_on = []   # the internet gateway: it must exist first
}

# ---------- Blackhole target: a network interface that is never attached ----------
resource "aws_network_interface" "blackhole" {
  subnet_id   = ""   # the FIRST database subnet's id
  description = ""   # say why this unattached interface exists

  tags = {
    Name = ""   # "<name prefix>-blackhole-eni"
  }
}

# ---------- Route tables: one per tier ----------
resource "aws_route_table" "frontend" {
  vpc_id = ""   # the VPC's id

  route {
    cidr_block = ""   # every address: the default route
    gateway_id = ""   # the internet gateway's id
  }

  tags = {
    Name = ""   # "<name prefix>-rt-frontend"
  }
}

resource "aws_route_table" "backend" {
  vpc_id = ""

  route {
    cidr_block     = ""   # every address
    nat_gateway_id = ""   # the NAT gateway's id
  }

  tags = {
    Name = ""   # "<name prefix>-rt-backend"
  }
}

resource "aws_route_table" "database" {
  vpc_id = ""

  route {
    cidr_block           = ""   # every address
    network_interface_id = ""   # the unattached interface's id
  }

  tags = {
    Name = ""   # "<name prefix>-rt-database"
  }
}

# ---------- Link each subnet to its tier's route table ----------
resource "aws_route_table_association" "frontend" {
  count          = ""   # one per frontend subnet
  subnet_id      = ""   # this copy's frontend subnet id
  route_table_id = ""   # the frontend route table's id
}

resource "aws_route_table_association" "backend" {
  count          = ""
  subnet_id      = ""
  route_table_id = ""
}

resource "aws_route_table_association" "database" {
  count          = ""
  subnet_id      = ""
  route_table_id = ""
}

# ---------- S3 gateway endpoint: free, keeps S3 traffic off the NAT ----------
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = ""   # the VPC's id
  service_name      = ""   # "com.amazonaws.<region>.s3"
  vpc_endpoint_type = ""   # the free, route-based kind
  route_table_ids   = []   # only the backend route table

  tags = {
    Name = ""   # "<name prefix>-s3-endpoint"
  }
}

==== AND DELETE THIS LINE ==== */

# =============================================================================
# STEP 5 · routing.tf · how each tier's traffic leaves the VPC


# ---------- Elastic IP: the NAT gateway's public address ----------
resource "aws_eip" "nat" {
  domain = "vpc" # where the address is used: a VPC

  tags = {
    Name = "${local.name_prefix}-nateip" # "<name prefix>-nat-eip"
  }
}

# ---------- NAT gateway (in frontend subnet a) ----------
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id            # the Elastic IP's id
  subnet_id     = aws_subnet.frontend[0].id # the FIRST frontend subnet's id: copy [0]

  tags = {
    Name = "${local.name_prefix}-nat" # "<name prefix>-nat"
  }

  depends_on = [aws_internet_gateway.main] # the internet gateway: it must exist first
}

# ---------- Blackhole target: a network interface that is never attached ----------
resource "aws_network_interface" "blackhole" {
  subnet_id   = aws_subnet.database[0].id                                                   # the FIRST database subnet's id
  description = "Never attached. Database default route points here so traffic is dropped." # say why this unattached interface exists

  tags = {
    Name = "${local.name_prefix}-blackholeeni" # "<name prefix>-blackhole-eni"
  }
}

# ---------- Route tables: one per tier ----------
resource "aws_route_table" "frontend" {
  vpc_id = aws_vpc.main.id # the VPC's id

  route {
    cidr_block = "0.0.0.0/0"                  # every address: the default route
    gateway_id = aws_internet_gateway.main.id # the internet gateway's id
  }

  tags = {
    Name = "${local.name_prefix}-rt-frontend" # "<name prefix>-rt-frontend"
  }
}

resource "aws_route_table" "backend" {
  vpc_id = aws_vpc.main.id # the VPC's id

  route {
    cidr_block     = "0.0.0.0/0"             # every address
    nat_gateway_id = aws_nat_gateway.main.id # the NAT gateway's id
  }

  tags = {
    Name = "${local.name_prefix}-rt-backend" # "<name prefix>-rt-backend"
  }
}

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id # the VPC's id

  route {
    cidr_block           = "0.0.0.0/0"                        # every address
    network_interface_id = aws_network_interface.blackhole.id # the unattached interface's id
  }

  tags = {
    Name = "${local.name_prefix}-rt-database" # "<name prefix>-rt-database"
  }
}

# ---------- Link each subnet to its tier's route table ----------
resource "aws_route_table_association" "frontend" {
  count          = length(aws_subnet.frontend)         # one per frontend subnet
  subnet_id      = aws_subnet.frontend[count.index].id # this copy's frontend subnet id
  route_table_id = aws_route_table.frontend.id         # the frontend route table's id
}

resource "aws_route_table_association" "backend" {
  count          = length(aws_subnet.backend)         # one per backend subnet
  subnet_id      = aws_subnet.backend[count.index].id # this copy's backend subnet id
  route_table_id = aws_route_table.backend.id         # the

}

resource "aws_route_table_association" "database" {
  count          = length(aws_subnet.database)         # one per database subnet
  subnet_id      = aws_subnet.database[count.index].id # this copy's database subnet id
  route_table_id = aws_route_table.database.id         # the database route table's id
}

# ---------- S3 gateway endpoint: free, keeps S3 traffic off the NAT ----------
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.main.id                  # the VPC's id
  service_name      = "com.amazonaws.${var.region}.s3" # "com.amazonaws.<region>.s3"
  vpc_endpoint_type = "Gateway"                        # the free, route-based kind
  route_table_ids   = [aws_route_table.backend.id]     # only the backend route table

  tags = {
    Name = "${local.name_prefix}-s3-endpoint" # "<name prefix>-s3-endpoint"
  }
}



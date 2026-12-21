# =============================================================================
# STEP 4 · network.tf · the VPC, its door to the internet, and 9 subnets
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# ""  = a value to type      [] = a list to fill      {} = a map to fill
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- VPC ----------
resource "aws_vpc" "main" {
  cidr_block           = ""   # the VPC's address range (an input)
  enable_dns_support   = ""   # true or false
  enable_dns_hostnames = ""   # true or false

  tags = {
    Name = ""   # "<name prefix>-vpc"
  }
}

# ---------- Internet gateway ----------
resource "aws_internet_gateway" "main" {
  vpc_id = ""   # the VPC's id

  tags = {
    Name = ""   # "<name prefix>-igw"
  }
}

# ---------- Subnets: 3 tiers x 3 AZs ----------
resource "aws_subnet" "frontend" {
  count             = ""   # how many copies: the length of the frontend CIDR list
  vpc_id            = ""   # the VPC's id
  cidr_block        = ""   # this copy's range: the list item at count.index
  availability_zone = ""   # this copy's AZ: the azs item at count.index

  tags = {
    Name = ""   # "<name prefix>-frontend-<this copy's AZ>"
    Tier = ""   # the tier's name
  }
}

resource "aws_subnet" "backend" {
  count             = ""   # the length of the backend CIDR list
  vpc_id            = ""
  cidr_block        = ""
  availability_zone = ""

  tags = {
    Name = ""   # "<name prefix>-backend-<this copy's AZ>"
    Tier = ""
  }
}

resource "aws_subnet" "database" {
  count             = ""   # the length of the database CIDR list
  vpc_id            = ""
  cidr_block        = ""
  availability_zone = ""

  tags = {
    Name = ""   # "<name prefix>-database-<this copy's AZ>"
    Tier = ""
  }
}

==== AND DELETE THIS LINE ==== */

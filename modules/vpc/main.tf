# Resource: VPC
resource "aws_vpc" "ansible_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-vpc"
    }
  )
}


# Resource: Public Subnet
resource "aws_subnet" "ansible_public_sub" {
  vpc_id                  = aws_vpc.ansible_vpc.id
  cidr_block              = var.public_subnet_cidrs[0]
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-public-subnet"
      Tier = "public"
    }
  )
}


# Resource: Private Subnet
resource "aws_subnet" "ansible_private_sub" {
  count = length(var.private_subnet_cidrs)

  vpc_id            = aws_vpc.ansible_vpc.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-private-subnet-${count.index + 1}"
      Tier = "private"
    }
  )
}


# Resource: Internet Gateway
resource "aws_internet_gateway" "ansible_igw" {
  vpc_id = aws_vpc.ansible_vpc.id

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-igw"
    }
  )
}


# Resource: Elastic IP
resource "aws_eip" "elastic_ip" {
  domain = "vpc"

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-eip"
    }
  )
}


# Resource: NAT Gateway
resource "aws_nat_gateway" "ansible_nat_gw" {
  allocation_id = aws_eip.elastic_ip.id
  subnet_id     = aws_subnet.ansible_public_sub.id

  depends_on = [
    aws_internet_gateway.ansible_igw
  ]

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-nat"
    }
  )
}


# Resource: Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.ansible_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ansible_igw.id
  }

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-public-rt"
    }
  )
}


# Resource: Public Route Table Association
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.ansible_public_sub.id
  route_table_id = aws_route_table.public.id
}


# Resource: Private Route Table
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.ansible_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.ansible_nat_gw.id
  }

  tags = merge(
    var.common_tags,
    {
      Name = "ansible-lab-private-rt"
    }
  )
}


# Resource: Private Route Table Association
resource "aws_route_table_association" "private" {
  count = length(var.private_subnet_cidrs)

  subnet_id      = aws_subnet.ansible_private_sub[count.index].id
  route_table_id = aws_route_table.private.id
}
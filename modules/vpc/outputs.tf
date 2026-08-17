output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.ansible_vpc.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.ansible_public_sub.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.ansible_private_sub[*].id
}

output "public_subnet_cidr" {
  description = "Public subnet CIDR"
  value       = aws_subnet.ansible_public_sub.cidr_block
}

output "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  value       = aws_subnet.ansible_private_sub[*].cidr_block
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.ansible_igw.id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.ansible_nat_gw.id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = aws_route_table.private.id
}
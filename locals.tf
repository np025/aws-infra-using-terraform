locals {
  public_subnet_cidrs = [
    for index, az in var.availability_zones :
    cidrsubnet(var.vpc_cidr, 8, index + 1)
  ]

  private_subnet_cidrs = [
    for index, az in var.availability_zones :
    cidrsubnet(var.vpc_cidr, 8, index + 11)
  ]

  common_tags = {
    project     = "ansible-aws-lab"
    Environment = "lab"
    ManagedBy   = "terraform"
  }
}
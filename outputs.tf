output "ansible_master_public_ip" {
  description = "Public IP of Ansible Master"
  value       = module.ec2.master_public_ip
}

output "ansible_master_private_ip" {
  description = "Private IP of Ansible Master"
  value       = module.ec2.master_private_ip
}

output "ansible_slave_private_ips" {
  description = "Private IPs of Ansible Slaves"
  value       = module.ec2.slave_private_ips
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_cidr" {
  value = module.vpc.public_subnet_cidr
}

output "private_subnet_cidrs" {
  value = module.vpc.private_subnet_cidrs
}
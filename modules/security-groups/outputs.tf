output "master_security_group_id" {
  value = aws_security_group.master.id
}

output "slave_security_group_id" {
  value = aws_security_group.slave.id
}
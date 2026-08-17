variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "master_security_group_id" {
  type = string
}

variable "slave_security_group_id" {
  type = string
}

variable "common_tags" {
  type = map(string)
}

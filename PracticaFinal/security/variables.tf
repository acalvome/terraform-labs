variable "vpc_id" {
  type = string
}

variable "security_group_name" {
  type = string
}

variable "ssh_ingress_cidr" {
  type        = string
  description = "CIDR permitido para SSH"
}

variable "tags" {
  type    = map(string)
}
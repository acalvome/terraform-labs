variable "ami" {
  type = string
  description = "ami del proyecto"
}

variable "instance_type" {
  type = string
  description = "tipo instancia de la vm"
}

variable "subnet_id" {
  type = string
  description = "subnet del ambiente"
}

variable "tags" {
  type = map(string)
}

variable "security_group_id" {
  type = string
}

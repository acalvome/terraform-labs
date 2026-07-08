variable "vpc_cidr" {
  type = string
  description = "vpc del ambiente"
}

variable "subnet_cidr" {
  type = string
  description = "ambiente del ambiente"
}

variable "tags" {
  type = map(string)
}

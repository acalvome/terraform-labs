variable "aws_region" {
  type = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "student_name" {
    type = string
    default = "ANDRES CALVO M"
}

variable "public_subnet_cidr" {
  type = list(string)
  default = ["10.0.1.0/24","10.0.2.0/24"]
}


# Fuera alcance tarea:
variable "private_subnet_cidr" {
  type = list(string)
  default = ["10.0.11.0/24","10.0.12.0/24"]
}
# Fuera alcance tarea:
variable "availability_zones" {
  type = list(string)
  default = ["us-east-1a","us-east-1b"]
}

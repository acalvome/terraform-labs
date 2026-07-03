# crea la vpc:
resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true

  tags = {
    #name = "lab-ANDRES-CALVO"
    name = "lab-${var.student_name}"
  }
}


# Fuera alcance tarea:
# crea 2 private subnets:
resource "aws_subnet" "private" {
  count = 2
  vpc_id = aws_vpc.myvpc.id
  cidr_block = var.private_subnet_cidr[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    #name = "lab-ANDRES-CALVO"
    name = "lab-private-subnet-${var.student_name}"
  }
}

# crea la vpc:
resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true

  tags = {
    owner = var.tags.owner
    Name = "VPC-${terraform.workspace}"
  }
}


resource "aws_subnet" "private" {
 vpc_id = aws_vpc.my_vpc.id
 cidr_block = var.subnet_cidr
 #availability_zone = var.availability_zones[count.index]

 tags = {
   owner = var.tags.owner
   Name = "Subnet-${terraform.workspace}"
 }
}
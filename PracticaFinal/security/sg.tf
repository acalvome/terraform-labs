resource "aws_security_group" "my_sg" {
  name        = var.security_group_name
  description = "Security Group  EC2"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_ingress_cidr]
  }

  tags = merge(
    var.tags,
    {
      Name = var.security_group_name
    }
  )
}
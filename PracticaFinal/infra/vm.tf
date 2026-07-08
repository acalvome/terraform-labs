resource "aws_instance" "my_vm" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  #key_name               = var.key_name

  associate_public_ip_address = true

  tags = merge(
    var.tags,
    {
      Name = "${terraform.workspace}-vm"
    }
  )
}
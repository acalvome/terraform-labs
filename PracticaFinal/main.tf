module "network" {
  source = "./network"
  vpc_cidr = lookup(var.vpc_cidr, terraform.workspace)
  subnet_cidr = lookup(var.subnet_cidr, terraform.workspace)
  tags = var.tags
}

module "my_ec2" {
  source = "./infra"
  ami = lookup(var.ami, terraform.workspace)
  instance_type = lookup(var.instancia, terraform.workspace)
  subnet_id = module.network.subnet_id

   tags = merge(
    var.tags
  ) 
}

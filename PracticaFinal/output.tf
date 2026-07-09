output "vpc_id" {
  description = "VPC ID"
  value = module.network.vpc_id
}

output "subnet_id" {
  description = "Subnet ID"
  value = module.network.subnet_id
}

output "vm_id" {
  description = "VM ID"
  value = module.my_ec2.vm_id
}

output "vm_ip" {
  description = "VM IP"
  value = module.my_ec2.vm_ip
}

output "vm_tag_name" {
  description = "VM Name"
  value = module.my_ec2.vm_tag_name
}

output "vm_az" {
  description = "AZ Name"
  value = module.my_ec2.vm_az
}

output "vm_sg" {
  description = "EC2 SG Name"
  value = module.my_security_group.security_group_id
}

output "owner" {
  description = "Owner"
  value = var.tags.owner
}
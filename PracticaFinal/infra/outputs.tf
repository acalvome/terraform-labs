output "vm_id" {
  description = "VM ID"
  value = aws_instance.my_vm.id
}

output "vm_ip" {
  description = "VM IP"
  value = aws_instance.my_vm.public_ip
}

output "vm_tag_name" {
  description = "VM Name"
  value = aws_instance.my_vm.tags_all.Name
}

output "vm_az" {
  description = "AZ Name"
  value = aws_instance.my_vm.availability_zone
}
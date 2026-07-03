resource "tls_private_key" "privateKey" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "key_file" {
  content  = tls_private_key.privateKey.private_key_pem
  filename = "key.pem"
}

output "key" {
  value = tls_private_key.privateKey.private_key_pem
  sensitive = false
}

output "key2" {
  value = tls_private_key.privateKey.private_key_pem_pkcs8
  sensitive = false
}

output "key3" {
  value = tls_private_key.privateKey.private_key_openssh
  sensitive = false
}
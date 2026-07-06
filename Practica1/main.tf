
# Generación de la clave criptográfica privada
resource "tls_private_key" rsa-4096-example {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Almacenamiento de la clave privada en un archivo local
resource "local_sensitive_file" "demo01" {
  content  = tls_private_key.rsa-4096-example.private_key_pem
  filename = "${var.key_name}.pem"
}

resource "aws_s3_bucket" "mybucket" {
  bucket = "${var.bucket_name}"
}

resource "aws_s3_object" "mykey" {
  bucket = aws_s3_bucket.mybucket.id
  key    = "${var.key_name}.pem"
  # source = [ASIGNAR EL CONTENIDO DE LA LLAVE EN FORMATO PEM DEL PUNTO 2.2]
  source = local_sensitive_file.demo01.filename
}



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
#resource "aws_subnet" "private" {
#  count = 2
#  vpc_id = aws_vpc.myvpc.id
#  cidr_block = var.private_subnet_cidr[count.index]
#  availability_zone = var.availability_zones[count.index]

#  tags = {
#    #name = "lab-ANDRES-CALVO"
#    name = "lab-private-subnet-${var.student_name}"
#  }
#}
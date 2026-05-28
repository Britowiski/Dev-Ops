# Buscando a imagem mais recente do Ubuntu 22.04 direto da AWS
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  # Esse número é o ID oficial da Canonical (empresa dona do Ubuntu)
  owners = ["099720109477"] 
}
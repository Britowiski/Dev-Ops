#Nesse trecho vamos informar o que vamos fazer mas puxando de uma variavel

resource "aws_vpc" "primeira_rede" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "Primeira vpc criada via terraform"
    }
}

#Agora vou estar criando uma sub-rede dentro da rede que já foi criada

resource "aws_subnet" "minha_subrede" {
    vpc_id = aws_vpc.primeira_rede.id 
    cidr_block = "10.0.1.0/24"

    tags = {
        Name = "Primeira-subnet-Terraform"
    }
}

resource "aws_instance" "meu_servidor" {
  # A MÁGICA ACONTECE AQUI: Em vez do código fixo "ami-0c72...", 
  # dizemos para o Terraform usar o ID que ele acabou de buscar!
  ami           = data.aws_ami.ubuntu.id 
  
  instance_type = "t2.micro"              
  subnet_id     = aws_subnet.minha_subrede.id 

  tags = {
    Name = "Meu-Primeiro-Servidor"
  }
}
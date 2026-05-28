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


resource "aws_internet_gateway" "meu_gateway" {
  vpc_id = aws_vpc.primeira_rede.id

  tags = {
    Name = "Gateway-Internet-Terraform"
  }
}


resource "aws_route_table" "tabela_publica" {
  vpc_id = aws_vpc.primeira_rede.id

 
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.meu_gateway.id
  }

  tags = {
    Name = "Tabela-Roteamento-Publica"
  }
}


resource "aws_route_table_association" "ligar_subrede_na_tabela" {
  subnet_id      = aws_subnet.minha_subrede.id
  route_table_id = aws_route_table.tabela_publica.id
}


resource "aws_security_group" "liberar_web" {
  name        = "liberar-http-docker"
  description = "Abre a porta 80 para acessar o container"
  vpc_id      = aws_vpc.primeira_rede.id

  
  ingress {
    description = "Permite HTTP de qualquer lugar da internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # 0.0.0.0/0 significa toda a internet
  }

  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 significa todos os protocolos
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Firewall-Docker"
  }
}


resource "aws_instance" "meu_servidor" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.minha_subrede.id
  
  
  vpc_security_group_ids      = [aws_security_group.liberar_web.id]
  
  
  associate_public_ip_address = true 

  
  user_data = <<-EOF
              #!/bin/bash
              
              sudo apt-get update -y

              
              sudo apt-get install -y docker.io docker-compose

              
              sudo systemctl start docker
              sudo systemctl enable docker

              
              mkdir -p /home/ubuntu/app

              
              # Tudo o que estiver entre 'INNER_EOF' será escrito dentro do arquivo
              cat << 'INNER_EOF' > /home/ubuntu/app/docker-compose.yml
              version: '3.8'

              services:
                meu-site:
                  image: nginx:latest
                  ports:
                    - "80:80"
                  restart: always
              INNER_EOF

              
              cd /home/ubuntu/app
              sudo docker-compose up -d
              EOF

  tags = {
    Name = "Servidor-Com-Docker"
  }
}
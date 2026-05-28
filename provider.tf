#Anotação para mim: Primeiro Bloco sugere qual vai ser o provider a origem e a versão

terraform { 
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

#Segundo bloco: avisa qual região da aws vamos utilizar

provider "aws" {
    region = var.regiao_aws
}

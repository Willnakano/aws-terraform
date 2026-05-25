terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configura o provedor da AWS
provider "aws" {
  region = "us-east-1"
  access_key = ""
  secret_key = ""
}

# Cria um Security Group (Firewall) para permitir acesso SSH à máquina
resource "aws_security_group" "permitir_ssh" {
  name        = "permitir_ssh_portfolio"
  description = "Permite acesso SSH para a instancia"

  ingress {
    description = "SSH de qualquer lugar"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-portfolio"
  }
}

# Cria a Instância EC2 (Máquina Virtual)
resource "aws_instance" "servidor_portfolio" {
  ami           = "ami-0866a3c8686eaeeba" # AMI do Ubuntu 24.04 LTS em us-east-1 (Elegível para o Free Tier)
  instance_type = "t3.micro"             # Tipo de máquina do nível gratuito

  vpc_security_group_ids = [aws_security_group.permitir_ssh.id]

  tags = {
    Name = "Instancia-Portfolio"
  }
}

# Mostra o IP público da máquina no terminal quando terminar
output "instancia_ip_publico" {
  value       = aws_instance.servidor_portfolio.public_ip
  description = "O endereço IP público da instância EC2"
}
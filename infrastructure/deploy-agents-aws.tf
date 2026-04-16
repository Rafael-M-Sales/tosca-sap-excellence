# Terraform - Provisionamento de Agentes Tosca DEX na AWS
# Autor: Rafael M. Sales
# Descrição: Provisiona instâncias Windows EC2 otimizadas para execução distribuída do Tosca.

provider "aws" {
  region = "us-east-1"
}

# Variáveis de Configuração
variable "tosca_agent_count" {
  default = 2
}

# Security Group para comunicação com o Tosca Server (On-Premise)
resource "aws_security_group" "tosca_dex_sg" {
  name        = "tosca-dex-agents-sg"
  description = "Permite traffic do Tosca Commander e DEX Server"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"] # Range interno da empresa
  }

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"] # Acesso RDP para troubleshooting
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Instâncias Windows para Agentes DEX
resource "aws_instance" "tosca_agent" {
  count         = var.tosca_agent_count
  ami           = "ami-0db18544c04239841" # Windows Server 2022 Base
  instance_type = "t3.large"
  key_name      = "tosca-ops-key"

  vpc_security_group_ids = [aws_security_group.tosca_dex_sg.id]

  tags = {
    Name        = "TOSCA-DEX-AGENT-${count.index + 1}"
    Environment = "QA-Ecosystem"
    Project     = "SAP-Automation"
  }

  user_data = <<-EOF
              <powershell>
              # Script inicial para download e instalação do Agente Tosca
              Write-Host "Iniciando provisionamento do Agente Tosca..."
              # Invoke-WebRequest -Uri "http://internal-repo/ToscaAgents.msi" -OutFile "C:\\ToscaAgents.msi"
              </powershell>
              EOF
}

output "agent_public_ips" {
  value = aws_instance.tosca_agent[*].public_ip
}

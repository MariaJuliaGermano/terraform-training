terraform {
  required_version = ">= 1.0"
  
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "local" {
}

resource "local_file" "config" {
  filename = "config.txt"
  content  = <<-EOT
    Nome do Projeto: ${var.nome_projeto}
    Versão: ${var.versao}
    Porta: ${var.porta}
    Ambiente: ${var.ambiente}
    
    Recursos: ${join(", ", var.recursos)}
    
    Configurações:
    - Timeout: ${var.config.timeout}s
    - Retries: ${var.config.retries}
  EOT
}


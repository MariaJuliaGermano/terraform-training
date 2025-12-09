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
  filename = "config-${local.nome_completo}.txt"
  content  = <<-EOT
    Projeto: ${local.nome_projeto}
    Versão: ${local.versao}
    Ambiente: ${local.ambiente}
    Nome Completo: ${local.nome_completo}
    
    Configurações:
    - Porta: ${local.config_atual.porta}
    - Debug: ${local.config_atual.debug}
    - Réplicas: ${local.config_atual.replicas}
    
    Criado em: ${local.timestamp}
  EOT
}


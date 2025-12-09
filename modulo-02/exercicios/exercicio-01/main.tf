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

# Arquivo usando string
resource "local_file" "info_projeto" {
  filename = "info.txt"
  content  = <<-EOT
    Nome do Projeto: ${var.nome_projeto}
    Versão: ${var.versao}
    Status: ${var.ativo ? "Ativo" : "Inativo"}
    
    Tags: ${join(", ", var.tags)}
    
    Configurações:
    - Ambiente: ${var.config["ambiente"]}
    - Região: ${var.config["regiao"]}
    - Timezone: ${var.config["timezone"]}
  EOT
}

# Arquivo usando lista
resource "local_file" "tags_file" {
  filename = "tags.txt"
  content  = join("\n", var.tags)
}

# Arquivo usando map
resource "local_file" "config_file" {
  filename = "config.txt"
  content  = <<-EOT
    Ambiente: ${var.config["ambiente"]}
    Região: ${var.config["regiao"]}
    Timezone: ${var.config["timezone"]}
  EOT
}


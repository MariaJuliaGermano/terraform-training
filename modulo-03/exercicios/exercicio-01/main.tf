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

# Resource 1: Arquivo base (sem dependências)
resource "local_file" "config_base" {
  filename = "config/base.txt"
  content  = <<-EOT
    Configuração Base
    Ambiente: Desenvolvimento
    Versão: 1.0.0
  EOT
}

# Resource 2: Arquivo que depende do base (dependência implícita)
resource "local_file" "config_app" {
  filename = "config/app.txt"
  content  = <<-EOT
    Configuração da Aplicação
    Baseado em: ${local_file.config_base.filename}
    
    Conteúdo da base:
    ${local_file.config_base.content}
  EOT
}

# Resource 3: Arquivo que depende do app (dependência implícita)
resource "local_file" "config_db" {
  filename = "config/database.txt"
  content  = <<-EOT
    Configuração do Banco de Dados
    Aplicação: ${local_file.config_app.filename}
    
    Host: localhost
    Porta: 5432
  EOT
}

# Resource 4: Arquivo final que consolida tudo (dependências explícitas)
resource "local_file" "config_final" {
  filename = "config/consolidado.txt"
  content  = <<-EOT
    ====================================
    CONFIGURAÇÃO CONSOLIDADA
    ====================================
    
    Base:
    ${local_file.config_base.content}
    
    Aplicação:
    ${local_file.config_app.content}
    
    Banco de Dados:
    ${local_file.config_db.content}
    
    ====================================
  EOT
  
  # Dependência explícita: garante que todos os outros sejam criados primeiro
  depends_on = [
    local_file.config_base,
    local_file.config_app,
    local_file.config_db
  ]
}


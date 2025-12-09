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
  # Provider local não precisa de configuração
}

# RESOURCE: Define um recurso que você quer criar e gerenciar
# Sintaxe: resource "TIPO_DO_PROVIDER" "NOME_UNICO" { ... }
resource "local_file" "meu_primeiro_arquivo" {
  # filename: caminho e nome do arquivo que será criado
  filename = "ola_terraform.txt"
  
  # content: conteúdo que será escrito no arquivo
  content = "Olá, Terraform! Este é meu primeiro recurso criado com IaC!"
}


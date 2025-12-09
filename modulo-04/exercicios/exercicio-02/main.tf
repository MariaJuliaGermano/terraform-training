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
  content  = "Configuração da aplicação"
}

resource "local_file" "readme" {
  filename = "README.md"
  content  = "Documentação do projeto"
}


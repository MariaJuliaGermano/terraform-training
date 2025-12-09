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

# Este resource será renomeado no exercício
resource "local_file" "config_antigo" {
  filename = "config.txt"
  content  = "Configuração inicial"
}

resource "local_file" "readme" {
  filename = "README.md"
  content  = "Documentação"
}


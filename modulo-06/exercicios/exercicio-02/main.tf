terraform {
  required_version = ">= 1.0"
  
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "local" {
}

provider "random" {
}

# Usar módulo do Registry para gerar nomes únicos
# Nota: Para este exercício, vamos simular usando o provider random
# Em projetos reais, você usaria módulos como:
# module "naming" {
#   source  = "cloudposse/label/null"
#   version = "0.25.0"
#   ...
# }

# Exemplo prático: usar random_id para gerar IDs únicos
resource "random_id" "app_id" {
  byte_length = 4
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Usar os valores gerados
resource "local_file" "config" {
  filename = "app-${random_id.app_id.hex}-${random_string.suffix.result}.txt"
  content  = <<-EOT
    ID da Aplicação: ${random_id.app_id.hex}
    Suffix: ${random_string.suffix.result}
    Nome Completo: app-${random_id.app_id.hex}-${random_string.suffix.result}
  EOT
}


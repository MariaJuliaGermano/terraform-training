# Este é um comentário em Terraform
# Arquivos .tf contêm a configuração da infraestrutura

# Bloco terraform: configurações gerais do Terraform
terraform {
  # Especifica a versão mínima do Terraform necessária
  required_version = ">= 1.0"
  
  # Bloco de providers necessários
  required_providers {
    # Provider local: permite trabalhar com arquivos e diretórios locais
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"  # Versão 2.4.x (qualquer patch)
    }
  }
}

# Bloco provider: configura o provider local
provider "local" {
  # Não precisa de configuração adicional para o provider local
}


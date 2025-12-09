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

resource "local_file" "exemplo" {
  filename = "exemplo.txt"
  content  = "Este é um exemplo de resource."
}


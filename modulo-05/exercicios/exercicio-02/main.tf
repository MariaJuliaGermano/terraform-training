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

resource "local_file" "arquivo1" {
  filename = "arquivo1.txt"
  content  = "Conteúdo 1"
}

resource "local_file" "arquivo2" {
  filename = "arquivo2.txt"
  content  = "Conteúdo 2"
}


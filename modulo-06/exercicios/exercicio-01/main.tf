terraform {
  required_version = ">= 1.0"
  
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

module "config1" {
  source = "./modulo/config"
  
  diretorio = "app1"
  conteudo  = "Configuração da aplicação 1"
}

module "config2" {
  source = "./modulo/config"
  
  diretorio = "app2"
  conteudo  = "Configuração da aplicação 2"
}


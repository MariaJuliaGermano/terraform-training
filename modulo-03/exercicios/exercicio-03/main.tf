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

# Data Source: Ler arquivo existente
data "local_file" "referencia" {
  filename = "referencia.txt"
}

# Usar for_each com map para criar arquivos por ambiente
resource "local_file" "config_ambientes" {
  for_each = var.ambientes
  
  filename = "ambientes/${each.key}/config.txt"
  content  = <<-EOT
    Ambiente: ${each.key}
    Descrição: ${each.value.descricao}
    Ativo: ${each.value.ativo ? "Sim" : "Não"}
    
    Referência: ${data.local_file.referencia.content}
  EOT
}

# Usar for_each com set para criar arquivos simples
resource "local_file" "arquivos_set" {
  for_each = toset(["arquivo1", "arquivo2", "arquivo3"])
  
  filename = "sets/${each.key}.txt"
  content  = <<-EOT
    Arquivo: ${each.key}
    Criado com for_each usando set
  EOT
}

# Arquivo que consolida informações de todos os ambientes
resource "local_file" "consolidado" {
  filename = "ambientes/CONSOLIDADO.txt"
  content  = <<-EOT
    ====================================
    CONFIGURAÇÕES CONSOLIDADAS
    ====================================
    
    Total de ambientes: ${length(local_file.config_ambientes)}
    
    Ambientes:
    ${join("\n", [for k, v in local_file.config_ambientes : "  - ${k}: ${v.filename}"])}
    
    Arquivos do set:
    ${join("\n", [for k, v in local_file.arquivos_set : "  - ${k}: ${v.filename}"])}
    
    ====================================
  EOT
  
  depends_on = [
    local_file.config_ambientes,
    local_file.arquivos_set
  ]
}


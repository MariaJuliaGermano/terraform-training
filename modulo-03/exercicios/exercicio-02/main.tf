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

# Criar 5 arquivos usando count
resource "local_file" "arquivos" {
  count    = 5
  filename = "arquivos/arquivo-${count.index}.txt"
  content  = <<-EOT
    Arquivo número ${count.index + 1} de 5
    Criado em: ${timestamp()}
    Índice: ${count.index}
  EOT
}

# Criar um arquivo índice que lista todos os arquivos
resource "local_file" "indice" {
  filename = "arquivos/INDICE.txt"
  content  = <<-EOT
    ====================================
    ÍNDICE DE ARQUIVOS
    ====================================
    
    Total de arquivos: ${length(local_file.arquivos)}
    
    Lista de arquivos:
    ${join("\n", [for i, arquivo in local_file.arquivos : "${i + 1}. ${arquivo.filename}"])}
    
    ====================================
  EOT
  
  depends_on = [local_file.arquivos]
}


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

# Exemplo 1: Interpolação simples
resource "local_file" "perfil_usuario" {
  filename = "perfil.txt"
  content  = <<-EOT
    ====================================
    PERFIL DO USUÁRIO
    ====================================
    
    Nome: ${var.nome_usuario}
    Idade: ${var.idade} anos
    
    Próximo aniversário: ${var.idade + 1} anos
    
    Salário mensal: R$ ${var.salario}
    Salário anual: R$ ${var.salario * 12}
    
    ====================================
  EOT
}

# Exemplo 2: Interpolação com expressões condicionais
resource "local_file" "status_usuario" {
  filename = "status.txt"
  content  = <<-EOT
    Usuário: ${var.nome_usuario}
    
    Status: ${var.idade >= 18 ? "Maior de idade" : "Menor de idade"}
    Categoria: ${var.idade < 30 ? "Jovem" : var.idade < 60 ? "Adulto" : "Idoso"}
    
    Salário: ${var.salario > 10000 ? "Alto" : var.salario > 5000 ? "Médio" : "Baixo"}
  EOT
}

# Exemplo 3: Interpolação com listas
resource "local_file" "projetos_usuario" {
  filename = "projetos.txt"
  content  = <<-EOT
    Usuário: ${var.nome_usuario}
    
    Total de projetos: ${length(var.projetos)}
    
    Projetos:
    ${join("\n", [for i, projeto in var.projetos : "${i + 1}. ${projeto}"])}
    
    Primeiro projeto: ${length(var.projetos) > 0 ? var.projetos[0] : "Nenhum"}
    Último projeto: ${length(var.projetos) > 0 ? var.projetos[length(var.projetos) - 1] : "Nenhum"}
  EOT
}

# Exemplo 4: Interpolação com formatação
resource "local_file" "relatorio" {
  filename = "relatorio.txt"
  content  = <<-EOT
    ====================================
    RELATÓRIO GERAL
    ====================================
    
    Data de geração: ${formatdate("DD/MM/YYYY", timestamp())}
    
    Informações do Usuário:
    - Nome completo: ${upper(var.nome_usuario)}
    - Nome em minúsculas: ${lower(var.nome_usuario)}
    - Primeiro nome: ${split(" ", var.nome_usuario)[0]}
    
    Cálculos:
    - Salário por dia: R$ ${var.salario / 30}
    - Salário por hora (8h/dia): R$ ${var.salario / 30 / 8}
    
    ====================================
  EOT
}


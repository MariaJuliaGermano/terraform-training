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

# Exemplo 1: Manipulação de Strings
resource "local_file" "strings" {
  filename = "strings.txt"
  content  = <<-EOT
    ====================================
    MANIPULAÇÃO DE STRINGS
    ====================================
    
    Texto original: "${var.texto_para_processar}"
    Texto em maiúsculas: "${upper(var.texto_para_processar)}"
    Texto em minúsculas: "${lower(var.texto_para_processar)}"
    Texto substituído: "${replace(var.texto_para_processar, "INCRÍVEL", "FANTÁSTICO")}"
    
    Tamanho do texto: ${length(var.texto_para_processar)} caracteres
    
    ====================================
  EOT
}

# Exemplo 2: Trabalhando com Listas
resource "local_file" "listas" {
  filename = "listas.txt"
  content  = <<-EOT
    ====================================
    MANIPULAÇÃO DE LISTAS
    ====================================
    
    Lista original: [${join(", ", [for n in var.lista_numeros : tostring(n)])}]
    
    Tamanho da lista: ${length(var.lista_numeros)} elementos
    Primeiro elemento: ${element(var.lista_numeros, 0)}
    Último elemento: ${element(var.lista_numeros, length(var.lista_numeros) - 1)}
    Elemento do meio: ${element(var.lista_numeros, length(var.lista_numeros) / 2)}
    
    Primeiros 3 elementos: [${join(", ", [for n in slice(var.lista_numeros, 0, 3) : tostring(n)])}]
    Últimos 3 elementos: [${join(", ", [for n in slice(var.lista_numeros, length(var.lista_numeros) - 3, length(var.lista_numeros)) : tostring(n)])}]
    
    Contém o número 50? ${contains(var.lista_numeros, 50)}
    Contém o número 150? ${contains(var.lista_numeros, 150)}
    
    Soma dos números: ${sum(var.lista_numeros)}
    Máximo: ${max(var.lista_numeros)}
    Mínimo: ${min(var.lista_numeros)}
    
    ====================================
  EOT
}

# Exemplo 3: Trabalhando com Maps
resource "local_file" "maps" {
  filename = "maps.txt"
  content  = <<-EOT
    ====================================
    MANIPULAÇÃO DE MAPS
    ====================================
    
    Configuração original:
    ${join("\n", [for k, v in var.configuracao : "  ${k} = ${v}"])}
    
    Chaves do map: [${join(", ", keys(var.configuracao))}]
    Valores do map: [${join(", ", values(var.configuracao))}]
    
    Total de configurações: ${length(var.configuracao)}
    
    Configuração específica:
    - Nome da app: ${var.configuracao["app_name"]}
    - Ambiente: ${upper(var.configuracao["environment"])}
    - Versão: ${var.configuracao["version"]}
    
    ====================================
  EOT
}

# Exemplo 4: Processamento de Dados Brutos
resource "local_file" "processamento" {
  filename = "processamento.txt"
  content  = <<-EOT
    ====================================
    PROCESSAMENTO DE DADOS
    ====================================
    
    Dados brutos: "${var.dados_brutos}"
    
    Processamento:
    ${join("\n", [for par in split(",", var.dados_brutos) : "  - ${par}"])}
    
    Dados como map:
    ${join("\n", [for par in split(",", var.dados_brutos) : "    ${split(":", par)[0]} = ${split(":", par)[1]}"])}
    
    ====================================
  EOT
}

# Exemplo 5: Conversão de Tipos
resource "local_file" "conversao" {
  filename = "conversao.txt"
  content  = <<-EOT
    ====================================
    CONVERSÃO DE TIPOS
    ====================================
    
    Números como strings:
    ${join("\n", [for n in var.lista_numeros : "  ${tostring(n)} (tipo: string)"])}
    
    String para número (exemplo):
    String "42" convertida: ${tonumber("42")}
    
    Lista para set (remove duplicatas):
    Lista com duplicatas: [1, 2, 2, 3, 3, 3]
    Set sem duplicatas: ${join(", ", [for n in toset([1, 2, 2, 3, 3, 3]) : tostring(n)])}
    
    ====================================
  EOT
}

# Exemplo 6: Funções Avançadas
resource "local_file" "avancado" {
  filename = "avancado.txt"
  content  = <<-EOT
    ====================================
    FUNÇÕES AVANÇADAS
    ====================================
    
    Formatação de string:
    ${format("Olá, %s! Você tem %d anos e trabalha como %s.", "João", 30, "Desenvolvedor")}
    
    Coalesce (primeiro valor não-nulo):
    ${coalesce("", "", "Valor encontrado!")}
    
    Lookup em map com valor padrão:
    ${lookup(var.configuracao, "app_name", "Não encontrado")}
    ${lookup(var.configuracao, "nao_existe", "Valor padrão")}
    
    ====================================
  EOT
}


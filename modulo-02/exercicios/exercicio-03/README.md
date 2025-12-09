# Exercício 3: Usar Funções do Terraform para Manipular Dados

## 🎯 Objetivo

Neste exercício, você vai:
- Aprender funções built-in do Terraform
- Manipular strings, listas e maps
- Converter entre tipos de dados
- Aplicar funções em cenários práticos

## 📚 Conceitos Ensinados

- Funções de string: `upper()`, `lower()`, `replace()`, `split()`, `join()`
- Funções de lista: `length()`, `element()`, `contains()`, `slice()`
- Funções de map: `keys()`, `values()`, `merge()`
- Funções de conversão: `tostring()`, `tonumber()`, `toset()`
- Funções de arquivo: `file()`, `templatefile()`

## 🔧 O Que Você Vai Fazer

1. Criar arquivos usando diferentes funções do Terraform
2. Manipular strings e listas
3. Trabalhar com conversão de tipos
4. Aplicar funções em cenários reais

## 📝 Passo a Passo

### Passo 1: Criar Dados de Entrada

Crie `variables.tf`:

```hcl
variable "dados_brutos" {
  description = "Dados brutos para processamento"
  type        = string
  default     = "nome:João,idade:30,cidade:São Paulo,profissão:Desenvolvedor"
}

variable "lista_numeros" {
  description = "Lista de números"
  type        = list(number)
  default     = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
}

variable "configuracao" {
  description = "Configuração como map"
  type        = map(string)
  default = {
    app_name    = "Minha Aplicação"
    environment = "production"
    version     = "1.0.0"
    region      = "us-east-1"
  }
}

variable "texto_para_processar" {
  description = "Texto para manipular"
  type        = string
  default     = "  Terraform é INCRÍVEL para IaC!  "
}
```

### Passo 2: Criar Arquivos Usando Funções

Crie `main.tf`:

```hcl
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
```

### Passo 3: Executar Terraform

```bash
terraform init
terraform plan
terraform apply
```

### Passo 4: Verificar os Arquivos

```bash
# Windows PowerShell
Get-Content strings.txt
Get-Content listas.txt
Get-Content maps.txt
Get-Content processamento.txt
Get-Content conversao.txt
Get-Content avancado.txt

# Linux/Mac
cat strings.txt
cat listas.txt
cat maps.txt
cat processamento.txt
cat conversao.txt
cat avancado.txt
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Usou funções de string: `upper()`, `lower()`, `replace()`, `split()`, `join()`
- [ ] Trabalhou com funções de lista: `length()`, `element()`, `contains()`, `slice()`, `sum()`, `max()`, `min()`
- [ ] Aplicou funções de map: `keys()`, `values()`
- [ ] Converteu tipos: `tostring()`, `tonumber()`, `toset()`
- [ ] Usou funções avançadas: `format()`, `coalesce()`, `lookup()`
- [ ] Todos os arquivos foram criados e contêm o conteúdo esperado

## 💡 Funções Mais Usadas

### Strings
- `upper(str)`: Converte para maiúsculas
- `lower(str)`: Converte para minúsculas
- `replace(str, old, new)`: Substitui texto
- `split(separator, str)`: Divide string em lista
- `join(separator, list)`: Junta lista em string
- `substr(str, offset, length)`: Extrai substring

### Listas
- `length(list)`: Tamanho da lista
- `element(list, index)`: Elemento por índice
- `contains(list, value)`: Verifica se contém
- `slice(list, start, end)`: Fatia da lista
- `sum(list)`: Soma de números
- `max(list)`: Valor máximo
- `min(list)`: Valor mínimo

### Maps
- `keys(map)`: Lista de chaves
- `values(map)`: Lista de valores
- `merge(...maps)`: Mescla maps
- `lookup(map, key, default)`: Busca com padrão

## 🐛 Problemas Comuns

**Erro: "function not found"**
- Solução: Verifique a sintaxe e se a função existe na versão do Terraform

**Erro com índices**
- Solução: Lembre-se que índices começam em 0

**Erro de tipo**
- Solução: Use funções de conversão quando necessário

## 🚀 Desafio Extra (Opcional)

1. Crie um arquivo JSON usando `jsonencode()` com dados complexos
2. Use `file()` para ler um arquivo existente e processá-lo
3. Crie um arquivo YAML manualmente usando funções de formatação
4. Use `templatefile()` com um arquivo de template externo
5. Crie uma função personalizada usando `locals` para reutilizar lógica


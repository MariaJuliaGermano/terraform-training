# Exercício 1: Trabalhar com Diferentes Tipos de Dados

## 🎯 Objetivo

Neste exercício, você vai:
- Praticar com todos os tipos de dados do Terraform
- Criar variáveis de diferentes tipos
- Usar esses valores em resources
- Entender quando usar cada tipo

## 📚 Conceitos Ensinados

- Tipos primitivos: string, number, bool
- Tipos de coleção: list, map, set
- Declaração de variáveis com tipos
- Uso de valores em resources

## 🔧 O Que Você Vai Fazer

1. Criar variáveis de diferentes tipos
2. Usar essas variáveis para criar arquivos com conteúdo variado
3. Trabalhar com listas e maps
4. Ver como os tipos se comportam na prática

## 📝 Passo a Passo

### Passo 1: Criar Arquivo de Variáveis

Crie um arquivo `variables.tf` com variáveis de diferentes tipos:

```hcl
# Tipo: string (texto)
variable "nome_projeto" {
  description = "Nome do projeto"
  type        = string
  default     = "Meu Projeto"
}

# Tipo: number (número)
variable "versao" {
  description = "Versão do projeto"
  type        = number
  default     = 1
}

# Tipo: bool (booleano)
variable "ativo" {
  description = "Se o projeto está ativo"
  type        = bool
  default     = true
}

# Tipo: list (lista)
variable "tags" {
  description = "Tags do projeto"
  type        = list(string)
  default     = ["desenvolvimento", "terraform", "iac"]
}

# Tipo: map (mapa/dicionário)
variable "config" {
  description = "Configurações do projeto"
  type        = map(string)
  default = {
    ambiente = "dev"
    regiao   = "us-east-1"
    timezone = "UTC"
  }
}
```

### Passo 2: Criar Resources que Usam Essas Variáveis

Crie um arquivo `main.tf`:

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

# Arquivo usando string
resource "local_file" "info_projeto" {
  filename = "info.txt"
  content  = <<-EOT
    Nome do Projeto: ${var.nome_projeto}
    Versão: ${var.versao}
    Status: ${var.ativo ? "Ativo" : "Inativo"}
    
    Tags: ${join(", ", var.tags)}
    
    Configurações:
    - Ambiente: ${var.config["ambiente"]}
    - Região: ${var.config["regiao"]}
    - Timezone: ${var.config["timezone"]}
  EOT
}

# Arquivo usando lista
resource "local_file" "tags_file" {
  filename = "tags.txt"
  content  = join("\n", var.tags)
}

# Arquivo usando map
resource "local_file" "config_file" {
  filename = "config.txt"
  content  = <<-EOT
    Ambiente: ${var.config["ambiente"]}
    Região: ${var.config["regiao"]}
    Timezone: ${var.config["timezone"]}
  EOT
}
```

### Passo 3: Executar Terraform

```bash
terraform init
terraform plan
terraform apply
```

### Passo 4: Verificar os Arquivos Criados

Verifique o conteúdo dos arquivos criados:

```bash
# Windows PowerShell
Get-Content info.txt
Get-Content tags.txt
Get-Content config.txt

# Linux/Mac
cat info.txt
cat tags.txt
cat config.txt
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Criou variáveis de todos os tipos principais
- [ ] Usou variáveis string, number e bool em resources
- [ ] Trabalhou com listas usando `join()`
- [ ] Acessou valores de maps usando `var.map["chave"]`
- [ ] Executou `terraform apply` com sucesso
- [ ] Verificou que os arquivos foram criados corretamente

## 💡 Conceitos Importantes

### Acessando Valores de Maps

```hcl
# Sintaxe: var.nome_map["chave"]
var.config["ambiente"]  # "dev"
```

### Trabalhando com Listas

```hcl
# Juntar lista em string
join(", ", var.tags)  # "desenvolvimento, terraform, iac"

# Acessar elemento específico (índice começa em 0)
element(var.tags, 0)  # "desenvolvimento"
```

### Expressões Condicionais

```hcl
# Operador ternário: condição ? valor_se_verdadeiro : valor_se_falso
var.ativo ? "Ativo" : "Inativo"
```

## 🐛 Problemas Comuns

**Erro: "Invalid value for input variable"**
- Solução: Verifique se o tipo da variável corresponde ao valor fornecido

**Erro ao acessar map: "key not found"**
- Solução: Certifique-se de que a chave existe no map

**Erro com lista: "index out of bounds"**
- Solução: Verifique se o índice existe na lista

## 🚀 Desafio Extra (Opcional)

1. Crie uma variável do tipo `object` com estrutura específica
2. Crie uma variável do tipo `tuple` com tipos específicos
3. Use a função `length()` para contar elementos de listas
4. Use a função `keys()` e `values()` para trabalhar com maps
5. Crie um arquivo JSON usando `jsonencode()` para serializar um map


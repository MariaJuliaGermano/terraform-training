# Exercício 3: Organizar Projeto Seguindo Boas Práticas

## 🎯 Objetivo

Neste exercício, você vai:
- Organizar um projeto Terraform seguindo boas práticas
- Separar código em arquivos lógicos
- Aplicar padrões de nomenclatura
- Criar documentação adequada
- Estruturar projeto profissionalmente

## 📚 Conceitos Ensinados

- Estrutura de diretórios profissional
- Separação de código por função
- Padrões de nomenclatura
- Documentação de código
- Organização de variáveis e outputs

## 🔧 O Que Você Vai Fazer

1. Criar estrutura de diretórios profissional
2. Separar código em arquivos lógicos
3. Aplicar padrões de nomenclatura
4. Criar documentação
5. Organizar variáveis e outputs

## 📝 Passo a Passo

### Passo 1: Criar Estrutura de Diretórios

Crie a seguinte estrutura:

```
projeto-profissional/
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── locals.tf
├── README.md
└── .gitignore
```

### Passo 2: Separar Código por Função

#### providers.tf

```hcl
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
```

#### variables.tf

```hcl
variable "app_name" {
  description = "Nome da aplicação"
  type        = string
  
  validation {
    condition     = length(var.app_name) >= 3
    error_message = "O nome deve ter pelo menos 3 caracteres."
  }
}

variable "environment" {
  description = "Ambiente de execução"
  type        = string
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Ambiente deve ser: dev, staging ou prod."
  }
}
```

#### locals.tf

```hcl
locals {
  # Nome completo da aplicação
  app_id = "${var.app_name}-${var.environment}"
  
  # Timestamp
  timestamp = timestamp()
  
  # Tags comuns
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    CreatedAt   = local.timestamp
  }
}
```

#### main.tf

```hcl
# Gerar ID único para a aplicação
resource "random_id" "app_id" {
  byte_length = 4
}

# Arquivo de configuração principal
resource "local_file" "config" {
  filename = "${local.app_id}/config.json"
  content = jsonencode({
    app_name    = var.app_name
    environment = var.environment
    app_id      = random_id.app_id.hex
    created_at  = local.timestamp
    tags        = local.common_tags
  })
}

# Arquivo de documentação
resource "local_file" "readme" {
  filename = "${local.app_id}/README.md"
  content  = <<-EOT
    # ${upper(local.app_id)}
    
    Aplicação: ${var.app_name}
    Ambiente: ${var.environment}
    ID: ${random_id.app_id.hex}
    
    Criado em: ${local.timestamp}
    
    ## Tags
    ${join("\n", [for k, v in local.common_tags : "- ${k}: ${v}"])}
  EOT
}
```

#### outputs.tf

```hcl
output "app_id" {
  description = "ID completo da aplicação"
  value       = local.app_id
}

output "app_uuid" {
  description = "UUID único da aplicação"
  value       = random_id.app_id.hex
}

output "config_file" {
  description = "Caminho do arquivo de configuração"
  value       = local_file.config.filename
}

output "summary" {
  description = "Resumo da aplicação"
  value = {
    app_name    = var.app_name
    environment = var.environment
    app_id      = local.app_id
    uuid        = random_id.app_id.hex
  }
}
```

### Passo 3: Criar Documentação

#### README.md

```markdown
# Projeto Terraform Profissional

Este projeto demonstra boas práticas de organização de código Terraform.

## Estrutura

- `providers.tf`: Configuração de providers
- `variables.tf`: Variáveis de entrada
- `locals.tf`: Valores calculados
- `main.tf`: Recursos principais
- `outputs.tf`: Valores de saída

## Uso

1. Configure variáveis em `terraform.tfvars`
2. Execute `terraform init`
3. Execute `terraform plan`
4. Execute `terraform apply`

## Variáveis

- `app_name`: Nome da aplicação
- `environment`: Ambiente (dev, staging, prod)
```

### Passo 4: Criar .gitignore

```gitignore
# Terraform
.terraform/
terraform.tfstate
terraform.tfstate.backup
.terraform.lock.hcl

# Arquivos gerados
*-*/
*.log
```

### Passo 5: Executar

```bash
terraform init
terraform plan
terraform apply
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Código separado em arquivos lógicos
- [ ] Padrões de nomenclatura aplicados
- [ ] Documentação criada
- [ ] Estrutura profissional
- [ ] Variáveis e outputs organizados
- [ ] .gitignore configurado

## 💡 Boas Práticas Aplicadas

### Separação de Código

- **providers.tf**: Apenas configuração de providers
- **variables.tf**: Todas as variáveis
- **locals.tf**: Todos os locals
- **main.tf**: Recursos principais
- **outputs.tf**: Todos os outputs

### Nomenclatura

- Resources: `local_file.config`
- Variáveis: `var.app_name`
- Locals: `local.app_id`
- Outputs: `output.app_id`

### Documentação

- README.md explicativo
- Comentários onde necessário
- Descrições em variáveis e outputs

## 🐛 Problemas Comuns

**Código muito grande em um arquivo**
- Solução: Separe em múltiplos arquivos por função

**Nomenclatura inconsistente**
- Solução: Defina padrões e siga-os

**Falta de documentação**
- Solução: Adicione README.md e comentários

## 🚀 Desafio Extra (Opcional)

1. Crie estrutura com módulos
2. Adicione validações avançadas
3. Crie templates para novos projetos
4. Adicione CI/CD básico
5. Documente processo de deploy


# Exercício 1: Criar Múltiplos Resources com Dependências

## 🎯 Objetivo

Neste exercício, você vai:
- Criar múltiplos resources relacionados
- Entender dependências implícitas
- Usar `depends_on` para dependências explícitas
- Ver a ordem de criação dos recursos

## 📚 Conceitos Ensinados

- Múltiplos resources
- Dependências implícitas (referências)
- Dependências explícitas (`depends_on`)
- Ordem de execução do Terraform

## 🔧 O Que Você Vai Fazer

1. Criar um arquivo de configuração base
2. Criar arquivos que dependem do arquivo base
3. Criar um arquivo final que consolida tudo
4. Observar a ordem de criação

## 📝 Passo a Passo

### Passo 1: Criar o Arquivo Base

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

# Resource 1: Arquivo base (sem dependências)
resource "local_file" "config_base" {
  filename = "config/base.txt"
  content  = <<-EOT
    Configuração Base
    Ambiente: Desenvolvimento
    Versão: 1.0.0
  EOT
}

# Resource 2: Arquivo que depende do base (dependência implícita)
resource "local_file" "config_app" {
  filename = "config/app.txt"
  content  = <<-EOT
    Configuração da Aplicação
    Baseado em: ${local_file.config_base.filename}
    
    Conteúdo da base:
    ${local_file.config_base.content}
  EOT
}

# Resource 3: Arquivo que depende do app (dependência implícita)
resource "local_file" "config_db" {
  filename = "config/database.txt"
  content  = <<-EOT
    Configuração do Banco de Dados
    Aplicação: ${local_file.config_app.filename}
    
    Host: localhost
    Porta: 5432
  EOT
}

# Resource 4: Arquivo final que consolida tudo (dependências explícitas)
resource "local_file" "config_final" {
  filename = "config/consolidado.txt"
  content  = <<-EOT
    ====================================
    CONFIGURAÇÃO CONSOLIDADA
    ====================================
    
    Base:
    ${local_file.config_base.content}
    
    Aplicação:
    ${local_file.config_app.content}
    
    Banco de Dados:
    ${local_file.config_db.content}
    
    ====================================
  EOT
  
  # Dependência explícita: garante que todos os outros sejam criados primeiro
  depends_on = [
    local_file.config_base,
    local_file.config_app,
    local_file.config_db
  ]
}
```

### Passo 2: Executar Terraform

```bash
terraform init
terraform plan
```

**Observe no plan:**
- A ordem em que os recursos serão criados
- As dependências mostradas

```bash
terraform apply
```

### Passo 3: Verificar Ordem de Criação

Execute `terraform apply` e observe a saída. Você verá algo como:

```
local_file.config_base: Creating...
local_file.config_base: Creation complete
local_file.config_app: Creating...
local_file.config_app: Creation complete
local_file.config_db: Creating...
local_file.config_db: Creation complete
local_file.config_final: Creating...
local_file.config_final: Creation complete
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Criou 4 resources relacionados
- [ ] Usou dependências implícitas (referências)
- [ ] Usou `depends_on` para dependência explícita
- [ ] Observou a ordem correta de criação
- [ ] Todos os arquivos foram criados na pasta `config/`

## 💡 Conceitos Importantes

### Dependência Implícita

Quando você referencia um resource em outro, o Terraform cria uma dependência automaticamente:

```hcl
content = local_file.config_base.content  # Dependência implícita
```

### Dependência Explícita

Use `depends_on` quando a dependência não é óbvia pelo código:

```hcl
depends_on = [local_file.config_base]
```

## 🐛 Problemas Comuns

**Erro: "Resource depends on itself"**
- Solução: Verifique referências circulares

**Recursos criados na ordem errada**
- Solução: Use `depends_on` para forçar ordem

## 🚀 Desafio Extra (Opcional)

1. Crie uma cadeia de 5 recursos dependentes
2. Use o provider `null` para criar um trigger
3. Crie um arquivo que depende de múltiplos outros recursos


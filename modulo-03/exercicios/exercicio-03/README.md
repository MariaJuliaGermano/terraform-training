# Exercício 3: Usar Data Sources e for_each

## 🎯 Objetivo

Neste exercício, você vai:
- Usar data sources para ler informações
- Usar `for_each` para criar recursos dinâmicos
- Trabalhar com maps e sets
- Combinar data sources com for_each

## 📚 Conceitos Ensinados

- Data sources
- Meta-argumento `for_each`
- Diferença entre `count` e `for_each`
- Trabalho com maps e sets

## 🔧 O Que Você Vai Fazer

1. Criar um data source para ler um arquivo
2. Usar `for_each` com um map para criar múltiplos recursos
3. Usar `for_each` com um set
4. Combinar data sources com for_each

## 📝 Passo a Passo

### Passo 1: Criar Arquivo de Referência

Primeiro, crie manualmente um arquivo que será lido pelo data source:

```bash
# Windows PowerShell
New-Item -ItemType File -Path "referencia.txt" -Force
Set-Content -Path "referencia.txt" -Value "Este é um arquivo de referência"

# Linux/Mac
echo "Este é um arquivo de referência" > referencia.txt
```

### Passo 2: Criar Terraform com Data Source e for_each

Crie `main.tf`:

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

# Data Source: Ler arquivo existente
data "local_file" "referencia" {
  filename = "referencia.txt"
}

# Variável com map para for_each
variable "ambientes" {
  description = "Mapa de ambientes e suas configurações"
  type = map(object({
    descricao = string
    ativo     = bool
  }))
  default = {
    dev = {
      descricao = "Desenvolvimento"
      ativo     = true
    }
    staging = {
      descricao = "Staging"
      ativo     = true
    }
    prod = {
      descricao = "Produção"
      ativo     = false
    }
  }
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
```

### Passo 3: Executar Terraform

```bash
terraform init
terraform plan
terraform apply
```

### Passo 4: Verificar Resultados

```bash
# Windows PowerShell
Get-ChildItem -Recurse ambientes/
Get-ChildItem -Recurse sets/

# Linux/Mac
find ambientes/ -type f
find sets/ -type f
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Criou um data source que lê um arquivo
- [ ] Usou `for_each` com um map
- [ ] Usou `for_each` com um set
- [ ] Acessou valores usando `each.key` e `each.value`
- [ ] Criou arquivos consolidados
- [ ] Todos os arquivos foram criados corretamente

## 💡 Conceitos Importantes

### for_each com Map

```hcl
for_each = {
  key1 = value1
  key2 = value2
}

# Acessar
each.key    # "key1", "key2"
each.value  # value1, value2
```

### for_each com Set

```hcl
for_each = toset(["item1", "item2"])

# Acessar
each.key   # "item1", "item2"
each.value # "item1", "item2" (igual ao key em sets)
```

### Acessar Recursos Criados com for_each

```hcl
# Acesso por chave
local_file.config_ambientes["dev"]
local_file.config_ambientes["prod"]

# Iterar sobre todos
[for k, v in local_file.config_ambientes : v.filename]
```

### count vs for_each

- **count**: Usado quando você tem um número fixo de recursos
- **for_each**: Usado quando você tem uma lista/map de valores únicos

## 🐛 Problemas Comuns

**Erro: "for_each value must be a map or set"**
- Solução: Use `toset()` ou `tomap()` para converter

**Erro: "Duplicate key in for_each"**
- Solução: Verifique se há chaves duplicadas no map/set

## 🚀 Desafio Extra (Opcional)

1. Crie um data source que lê múltiplos arquivos
2. Use `for_each` com um map complexo (objetos aninhados)
3. Combine `for_each` com funções do Terraform
4. Crie recursos condicionais baseados em valores do for_each


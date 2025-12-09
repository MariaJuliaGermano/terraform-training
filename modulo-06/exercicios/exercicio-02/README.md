# Exercício 2: Usar Módulo do Terraform Registry

## 🎯 Objetivo

Neste exercício, você vai:
- Usar um módulo do Terraform Registry
- Entender como encontrar módulos úteis
- Configurar um módulo remoto
- Usar outputs de módulos remotos

## 📚 Conceitos Ensinados

- Terraform Registry
- Módulos remotos
- Versionamento de módulos
- Uso de módulos da comunidade

## 🔧 O Que Você Vai Fazer

1. Encontrar um módulo útil no Registry
2. Usar o módulo em seu código
3. Configurar variáveis do módulo
4. Usar outputs do módulo

## 📝 Passo a Passo

### Passo 1: Explorar Terraform Registry

Acesse: https://registry.terraform.io/

Procure por módulos úteis. Para este exercício, vamos usar um módulo simples que gera nomes aleatórios.

### Passo 2: Usar Módulo do Registry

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

# Usar módulo do Registry para gerar nomes únicos
# Nota: Para este exercício, vamos simular usando o provider random
# Em projetos reais, você usaria módulos como:
# module "naming" {
#   source  = "cloudposse/label/null"
#   version = "0.25.0"
#   ...
# }

# Exemplo prático: usar random_id para gerar IDs únicos
resource "random_id" "app_id" {
  byte_length = 4
}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Usar os valores gerados
resource "local_file" "config" {
  filename = "app-${random_id.app_id.hex}-${random_string.suffix.result}.txt"
  content  = <<-EOT
    ID da Aplicação: ${random_id.app_id.hex}
    Suffix: ${random_string.suffix.result}
    Nome Completo: app-${random_id.app_id.hex}-${random_string.suffix.result}
  EOT
}
```

### Passo 3: Executar Terraform

```bash
terraform init
```

**O que acontece:**
- Terraform baixa o provider `random`
- Se você usasse um módulo do Registry, ele seria baixado aqui

```bash
terraform plan
terraform apply
```

### Passo 4: Explorar Módulos Reais (Opcional)

Para usar um módulo real do Registry:

1. Acesse https://registry.terraform.io/
2. Procure por "local" ou "file"
3. Encontre um módulo útil
4. Copie o exemplo de uso
5. Adapte para seu projeto

**Exemplo de módulo real:**
```hcl
module "example" {
  source  = "terraform-aws-modules/example/aws"
  version = "~> 1.0"
  
  # Variáveis do módulo
  name = "my-example"
}
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Entendeu como encontrar módulos no Registry
- [ ] Executou `terraform init` com providers
- [ ] Usou recursos que simulam uso de módulos
- [ ] Criou arquivos com nomes únicos gerados
- [ ] Entendeu como usar módulos remotos

## 💡 Conceitos Importantes

### Terraform Registry

- **Fonte**: https://registry.terraform.io/
- **Tipos**: Providers e Módulos
- **Verificação**: Módulos verificados são testados
- **Documentação**: Cada módulo tem documentação completa

### Versionamento de Módulos

```hcl
source  = "terraform-aws-modules/vpc/aws"
version = "~> 3.0"  # Aceita 3.0.x, mas não 4.0
```

### Módulos vs Providers

- **Providers**: Conectam com serviços (AWS, Azure, etc.)
- **Módulos**: Agrupam recursos para reutilização

## 🐛 Problemas Comuns

**Erro: "Failed to download module"**
- Solução: Verifique sua conexão com a internet

**Erro: "Module not found"**
- Solução: Verifique o caminho do módulo

**Erro de versão**
- Solução: Verifique se a versão especificada existe

## 🚀 Desafio Extra (Opcional)

1. Encontre um módulo real no Registry
2. Use-o em um projeto
3. Explore a documentação do módulo
4. Use múltiplos módulos do Registry
5. Crie um módulo próprio e publique (avançado)


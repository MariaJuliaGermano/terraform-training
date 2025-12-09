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

# ============================================
# ARQUIVO JSON
# ============================================
# Usando jsonencode() para gerar JSON válido automaticamente
resource "local_file" "config_json" {
  filename = "config.json"
  content = jsonencode({
    application = {
      name    = var.app_name
      version = var.app_version
    }
    environment = var.environment
    database = {
      host     = var.database.host
      port     = var.database.port
      name     = var.database.name
      username = var.database.username
      # Senha não incluída por segurança (em produção, use secrets)
    }
    api = {
      base_url = var.api.base_url
      timeout  = var.api.timeout
      retries  = var.api.retries
    }
    features  = var.features
    log_level = var.log_level
  })
}

# ============================================
# ARQUIVO YAML (formatação manual)
# ============================================
resource "local_file" "config_yaml" {
  filename = "config.yaml"
  content  = <<-EOT
application:
  name: ${var.app_name}
  version: ${var.app_version}

environment: ${var.environment}

database:
  host: ${var.database.host}
  port: ${var.database.port}
  name: ${var.database.name}
  username: ${var.database.username}
  password: ${var.database.password}

api:
  base_url: ${var.api.base_url}
  timeout: ${var.api.timeout}
  retries: ${var.api.retries}

features:
${join("\n", [for feature in var.features : "  - ${feature}"])}

log_level: ${var.log_level}
  EOT
}

# ============================================
# ARQUIVO PROPERTIES
# ============================================
resource "local_file" "config_properties" {
  filename = "config.properties"
  content  = <<-EOT
# Configuração da Aplicação
application.name=${var.app_name}
application.version=${var.app_version}

# Ambiente
environment=${var.environment}

# Banco de Dados
database.host=${var.database.host}
database.port=${var.database.port}
database.name=${var.database.name}
database.username=${var.database.username}
database.password=${var.database.password}

# API
api.base_url=${var.api.base_url}
api.timeout=${var.api.timeout}
api.retries=${var.api.retries}

# Features
features=${join(",", var.features)}

# Log
log.level=${var.log_level}
  EOT
}

# ============================================
# ARQUIVO .ENV (variáveis de ambiente)
# ============================================
resource "local_file" "config_env" {
  filename = ".env"
  content  = <<-EOT
# Aplicação
APP_NAME=${upper(replace(var.app_name, "-", "_"))}
APP_VERSION=${var.app_version}

# Ambiente
ENVIRONMENT=${upper(var.environment)}

# Banco de Dados
DB_HOST=${var.database.host}
DB_PORT=${var.database.port}
DB_NAME=${var.database.name}
DB_USERNAME=${var.database.username}
DB_PASSWORD=${var.database.password}

# API
API_BASE_URL=${var.api.base_url}
API_TIMEOUT=${var.api.timeout}
API_RETRIES=${var.api.retries}

# Features (separadas por vírgula)
FEATURES=${join(",", var.features)}

# Log
LOG_LEVEL=${var.log_level}
  EOT
}

# ============================================
# README.md GERADO AUTOMATICAMENTE
# ============================================
resource "local_file" "readme" {
  filename = "README.md"
  content  = <<-EOT
# ${upper(var.app_name)} - Configuração

Este diretório contém arquivos de configuração gerados automaticamente pelo Terraform.

## 📋 Informações da Aplicação

- **Nome**: ${var.app_name}
- **Versão**: ${var.app_version}
- **Ambiente**: ${upper(var.environment)}
- **Nível de Log**: ${var.log_level}

## 📁 Arquivos de Configuração

Os seguintes arquivos foram gerados:

1. **config.json** - Configuração em formato JSON
2. **config.yaml** - Configuração em formato YAML
3. **config.properties** - Configuração em formato Properties
4. **.env** - Variáveis de ambiente

## 🔧 Configurações

### Banco de Dados
- Host: ${var.database.host}
- Porta: ${var.database.port}
- Nome: ${var.database.name}
- Usuário: ${var.database.username}

### API
- Base URL: ${var.api.base_url}
- Timeout: ${var.api.timeout}s
- Retries: ${var.api.retries}

### Features Habilitadas

${join("\n", [for i, feature in var.features : "${i + 1}. ${feature}"])}

## 📝 Notas

- Estes arquivos foram gerados automaticamente
- **NÃO edite manualmente** - mudanças serão sobrescritas
- Para modificar, edite as variáveis do Terraform e execute `terraform apply`

## 🚀 Como Usar

### JSON
\`\`\`bash
# Ler configuração JSON
cat config.json | jq .
\`\`\`

### YAML
\`\`\`bash
# Ler configuração YAML
cat config.yaml
\`\`\`

### Properties
\`\`\`bash
# Carregar em aplicação Java/Spring
# As propriedades serão lidas automaticamente
\`\`\`

### .env
\`\`\`bash
# Carregar variáveis de ambiente
source .env
# ou
export \$(cat .env | xargs)
\`\`\`

---
*Gerado em: ${formatdate("DD/MM/YYYY HH:mm:ss", timestamp())}*
  EOT
}


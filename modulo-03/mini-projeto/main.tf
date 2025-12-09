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
    time = {
      source  = "hashicorp/time"
      version = "~> 0.9"
    }
  }
}

provider "local" {
}

provider "random" {
}

provider "time" {
}

# Timestamp estático para cada ambiente (criado uma vez)
resource "time_static" "criacao" {
  for_each = var.ambientes
}

# Gerar password aleatório para cada ambiente
resource "random_password" "secret" {
  for_each  = var.ambientes
  length    = 16
  special   = true
  min_lower = 2
  min_upper = 2
  min_numeric = 2
}

# Gerar ID único para cada ambiente
resource "random_id" "ambiente_id" {
  for_each    = var.ambientes
  byte_length = 4
}

# Arquivo de configuração principal para cada ambiente
resource "local_file" "config" {
  for_each = var.ambientes
  
  filename = "${each.key}/config.json"
  content = jsonencode({
    ambiente = each.key
    descricao = each.value.descricao
    porta_api = each.value.porta_api
    timeout = each.value.timeout
    max_usuarios = each.value.max_usuarios
    debug_enabled = each.value.debug_enabled
    ambiente_id = random_id.ambiente_id[each.key].hex
    criado_em = time_static.criacao[each.key].rfc3339
  })
}

# Arquivo .env para cada ambiente
resource "local_file" "env" {
  for_each = var.ambientes
  
  filename = "${each.key}/.env"
  content  = <<-EOT
# Configuração do ambiente ${upper(each.key)}
ENVIRONMENT=${upper(each.key)}
ENVIRONMENT_DESCRIPTION=${each.value.descricao}
API_PORT=${each.value.porta_api}
API_TIMEOUT=${each.value.timeout}
MAX_USERS=${each.value.max_usuarios}
DEBUG_ENABLED=${each.value.debug_enabled ? "true" : "false"}

# Secrets
SECRET_KEY=${random_password.secret[each.key].result}
ENVIRONMENT_ID=${random_id.ambiente_id[each.key].hex}

# Metadata
CREATED_AT=${time_static.criacao[each.key].rfc3339}
  EOT
  
  depends_on = [
    random_password.secret,
    random_id.ambiente_id,
    time_static.criacao
  ]
}

# Arquivo de documentação para cada ambiente
resource "local_file" "documentacao" {
  for_each = var.ambientes
  
  filename = "${each.key}/README.md"
  content  = <<-EOT
# Ambiente: ${upper(each.key)}

${each.value.descricao}

## Configurações

- **Porta da API**: ${each.value.porta_api}
- **Timeout**: ${each.value.timeout}s
- **Máximo de Usuários**: ${each.value.max_usuarios}
- **Debug Habilitado**: ${each.value.debug_enabled ? "Sim" : "Não"}

## Identificadores

- **ID do Ambiente**: \`${random_id.ambiente_id[each.key].hex}\`
- **Criado em**: ${time_static.criacao[each.key].rfc3339}

## Arquivos

- \`config.json\`: Configuração principal em JSON
- \`.env\`: Variáveis de ambiente
- \`README.md\`: Esta documentação

## ⚠️ Aviso

Os secrets neste ambiente são gerados automaticamente. Em produção, use um gerenciador de secrets adequado.

---
*Gerado automaticamente pelo Terraform*
  EOT
  
  depends_on = [
    local_file.config,
    local_file.env,
    random_id.ambiente_id,
    time_static.criacao
  ]
}

# Arquivo consolidado com informações de todos os ambientes
resource "local_file" "consolidado" {
  filename = "AMBIENTES.md"
  content  = <<-EOT
# Configurações de Ambientes

Este documento foi gerado automaticamente e lista todos os ambientes configurados.

## Resumo

Total de ambientes: ${length(var.ambientes)}

## Ambientes

${join("\n\n", [for k, v in var.ambientes : <<-AMBIENTE
### ${upper(k)}

- **Descrição**: ${v.descricao}
- **Porta API**: ${v.porta_api}
- **Timeout**: ${v.timeout}s
- **Max Usuários**: ${v.max_usuarios}
- **Debug**: ${v.debug_enabled ? "Habilitado" : "Desabilitado"}
- **ID**: \`${random_id.ambiente_id[k].hex}\`
- **Criado em**: ${time_static.criacao[k].rfc3339}
- **Config**: \`${k}/config.json\`
- **Env**: \`${k}/.env\`
AMBIENTE
])}

---
*Última atualização: ${timestamp()}*
  EOT
  
  depends_on = [
    local_file.config,
    local_file.env,
    local_file.documentacao
  ]
}


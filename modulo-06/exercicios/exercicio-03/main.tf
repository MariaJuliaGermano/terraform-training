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


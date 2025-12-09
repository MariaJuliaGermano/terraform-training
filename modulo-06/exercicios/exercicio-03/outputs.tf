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


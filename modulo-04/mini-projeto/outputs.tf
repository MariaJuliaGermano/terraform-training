output "app_id" {
  description = "ID da aplicação"
  value       = local.app_id
}

output "config_file" {
  description = "Arquivo de configuração criado"
  value       = local_file.config.filename
}

output "env_file" {
  description = "Arquivo .env criado"
  value       = local_file.env.filename
}

output "summary" {
  description = "Resumo da configuração"
  value = {
    app_name    = var.app_name
    environment = var.environment
    port        = var.port
    config      = local.config
  }
}


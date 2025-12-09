output "app_id" {
  description = "ID completo da aplicação"
  value       = local.app_id
}

output "config" {
  description = "Informações do módulo de configuração"
  value = {
    config_file = module.config.config_file
    env_file    = module.config.env_file
    diretorio   = module.config.diretorio
  }
}

output "app" {
  description = "Informações do módulo de aplicação"
  value = {
    app_file    = module.app.app_file
    config_file = module.app.config_file
    diretorio   = module.app.diretorio
  }
}

output "docs" {
  description = "Informações do módulo de documentação"
  value = {
    readme_file = module.docs.readme_file
    diretorio   = module.docs.diretorio
  }
}

output "summary" {
  description = "Resumo completo do projeto"
  value = {
    app_name    = var.app_name
    environment = var.environment
    version     = var.app_version
    app_id      = local.app_id
    port        = var.app_port
    active      = var.app_active
    created_at  = local.timestamp
  }
}


output "app_file" {
  description = "Caminho do arquivo principal da aplicação"
  value       = local_file.app_main.filename
}

output "config_file" {
  description = "Caminho do arquivo de configuração da aplicação"
  value       = local_file.app_config.filename
}

output "diretorio" {
  description = "Diretório onde os arquivos foram criados"
  value       = var.diretorio
}


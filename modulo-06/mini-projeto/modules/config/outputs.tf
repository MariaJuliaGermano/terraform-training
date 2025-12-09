output "config_file" {
  description = "Caminho do arquivo de configuração"
  value       = local_file.config.filename
}

output "env_file" {
  description = "Caminho do arquivo .env"
  value       = local_file.env.filename
}

output "diretorio" {
  description = "Diretório onde os arquivos foram criados"
  value       = var.diretorio
}


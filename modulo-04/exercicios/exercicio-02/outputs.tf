output "arquivo_config" {
  description = "Caminho do arquivo de configuração"
  value       = local_file.config.filename
}

output "arquivo_readme" {
  description = "Caminho do arquivo README"
  value       = local_file.readme.filename
}

output "todos_arquivos" {
  description = "Lista de todos os arquivos criados"
  value = [
    local_file.config.filename,
    local_file.readme.filename
  ]
}

output "resumo" {
  description = "Resumo dos recursos criados"
  value = {
    total_arquivos = 2
    arquivos = {
      config = local_file.config.filename
      readme = local_file.readme.filename
    }
  }
}


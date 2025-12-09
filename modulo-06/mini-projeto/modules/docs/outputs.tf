output "readme_file" {
  description = "Caminho do arquivo README"
  value       = local_file.readme.filename
}

output "diretorio" {
  description = "Diretório onde o arquivo foi criado"
  value       = var.diretorio
}


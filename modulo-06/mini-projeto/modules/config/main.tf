# Módulo: Config
# Gerencia arquivos de configuração

resource "local_file" "config" {
  filename = "${var.diretorio}/config.json"
  content = jsonencode({
    nome        = var.nome
    ambiente    = var.ambiente
    versao      = var.versao
    criado_em   = timestamp()
    configurado = true
  })
}

resource "local_file" "env" {
  filename = "${var.diretorio}/.env"
  content  = <<-EOT
APP_NAME=${var.nome}
ENVIRONMENT=${var.ambiente}
VERSION=${var.versao}
CREATED_AT=${timestamp()}
  EOT
}


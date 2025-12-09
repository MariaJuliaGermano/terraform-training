# Módulo: App
# Gerencia arquivos de aplicação

resource "local_file" "app_main" {
  filename = "${var.diretorio}/app.txt"
  content  = <<-EOT
    Aplicação: ${var.nome}
    Ambiente: ${var.ambiente}
    Porta: ${var.porta}
    Status: ${var.ativo ? "Ativa" : "Inativa"}
  EOT
}

resource "local_file" "app_config" {
  filename = "${var.diretorio}/app.config"
  content  = <<-EOT
port=${var.porta}
active=${var.ativo}
name=${var.nome}
environment=${var.ambiente}
  EOT
}


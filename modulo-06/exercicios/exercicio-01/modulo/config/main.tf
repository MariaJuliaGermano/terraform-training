resource "local_file" "config" {
  filename = "${var.diretorio}/config.txt"
  content  = var.conteudo
}


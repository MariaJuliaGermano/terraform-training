locals {
  # ID completo da aplicação
  app_id = "${var.app_name}-${var.environment}"
  
  # Timestamp
  timestamp = timestamp()
  
  # Estrutura do projeto
  estrutura = [
    "config/",
    "app/",
    "docs/"
  ]
}


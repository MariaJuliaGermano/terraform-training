terraform {
  required_version = ">= 1.0"
  
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "local" {
}

resource "local_file" "config" {
  filename = "${local.app_id}/config.json"
  content = jsonencode({
    app_name    = var.app_name
    environment = var.environment
    port        = var.port
    debug       = local.config.debug
    log_level   = local.config.log_level
    created_at  = local.timestamp
  })
}

resource "local_file" "env" {
  filename = "${local.app_id}/.env"
  content  = <<-EOT
APP_NAME=${var.app_name}
ENVIRONMENT=${var.environment}
PORT=${var.port}
DEBUG=${local.config.debug}
LOG_LEVEL=${local.config.log_level}
  EOT
}


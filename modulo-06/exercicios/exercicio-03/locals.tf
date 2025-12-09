locals {
  # Nome completo da aplicação
  app_id = "${var.app_name}-${var.environment}"
  
  # Timestamp
  timestamp = timestamp()
  
  # Tags comuns
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    CreatedAt   = local.timestamp
  }
}


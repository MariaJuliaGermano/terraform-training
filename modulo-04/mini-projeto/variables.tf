variable "app_name" {
  description = "Nome da aplicação"
  type        = string
  
  validation {
    condition     = length(var.app_name) >= 3
    error_message = "O nome deve ter pelo menos 3 caracteres."
  }
}

variable "environment" {
  description = "Ambiente"
  type        = string
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Ambiente deve ser: dev, staging ou prod."
  }
}

variable "port" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
  
  validation {
    condition     = var.port > 0 && var.port < 65536
    error_message = "Porta deve estar entre 1 e 65535."
  }
}


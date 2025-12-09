variable "app_name" {
  description = "Nome da aplicação"
  type        = string
  
  validation {
    condition     = length(var.app_name) >= 3
    error_message = "O nome deve ter pelo menos 3 caracteres."
  }
}

variable "environment" {
  description = "Ambiente de execução"
  type        = string
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Ambiente deve ser: dev, staging ou prod."
  }
}

variable "app_version" {
  description = "Versão da aplicação"
  type        = string
  default     = "1.0.0"
}

variable "app_port" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
  
  validation {
    condition     = var.app_port > 0 && var.app_port < 65536
    error_message = "A porta deve estar entre 1 e 65535."
  }
}

variable "app_active" {
  description = "Se a aplicação está ativa"
  type        = bool
  default     = true
}


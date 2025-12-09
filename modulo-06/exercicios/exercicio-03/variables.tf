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


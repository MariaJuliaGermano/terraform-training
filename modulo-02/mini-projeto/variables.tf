variable "app_name" {
  description = "Nome da aplicação"
  type        = string
  default     = "minha-aplicacao"
}

variable "app_version" {
  description = "Versão da aplicação"
  type        = string
  default     = "1.0.0"
}

variable "environment" {
  description = "Ambiente de execução"
  type        = string
  default     = "development"
  
  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "O ambiente deve ser: development, staging ou production."
  }
}

variable "database" {
  description = "Configurações do banco de dados"
  type = object({
    host     = string
    port     = number
    name     = string
    username = string
    password = string
  })
  default = {
    host     = "localhost"
    port     = 5432
    name     = "mydb"
    username = "admin"
    password = "secret"
  }
}

variable "api" {
  description = "Configurações da API"
  type = object({
    base_url = string
    timeout  = number
    retries  = number
  })
  default = {
    base_url = "https://api.example.com"
    timeout  = 30
    retries  = 3
  }
}

variable "features" {
  description = "Lista de features habilitadas"
  type        = list(string)
  default     = ["feature1", "feature2", "feature3"]
}

variable "log_level" {
  description = "Nível de log"
  type        = string
  default     = "INFO"
  
  validation {
    condition     = contains(["DEBUG", "INFO", "WARN", "ERROR"], var.log_level)
    error_message = "O nível de log deve ser: DEBUG, INFO, WARN ou ERROR."
  }
}


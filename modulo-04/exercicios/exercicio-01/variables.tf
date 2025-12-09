variable "nome_projeto" {
  description = "Nome do projeto"
  type        = string
  default     = "meu-projeto"
  
  validation {
    condition     = length(var.nome_projeto) >= 3 && length(var.nome_projeto) <= 50
    error_message = "O nome do projeto deve ter entre 3 e 50 caracteres."
  }
}

variable "versao" {
  description = "Versão do projeto (formato: X.Y.Z)"
  type        = string
  default     = "1.0.0"
  
  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.versao))
    error_message = "A versão deve estar no formato X.Y.Z (ex: 1.0.0)."
  }
}

variable "porta" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
  
  validation {
    condition     = var.porta > 0 && var.porta < 65536
    error_message = "A porta deve estar entre 1 e 65535."
  }
}

variable "ambiente" {
  description = "Ambiente de execução"
  type        = string
  default     = "dev"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.ambiente)
    error_message = "O ambiente deve ser: dev, staging ou prod."
  }
}

variable "recursos" {
  description = "Recursos habilitados"
  type        = list(string)
  default     = ["api", "database"]
}

variable "config" {
  description = "Configurações adicionais"
  type = object({
    timeout = number
    retries = number
  })
  default = {
    timeout = 30
    retries = 3
  }
}


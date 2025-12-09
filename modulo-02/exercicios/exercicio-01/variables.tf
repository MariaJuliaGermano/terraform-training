# Tipo: string (texto)
variable "nome_projeto" {
  description = "Nome do projeto"
  type        = string
  default     = "Meu Projeto"
}

# Tipo: number (número)
variable "versao" {
  description = "Versão do projeto"
  type        = number
  default     = 1
}

# Tipo: bool (booleano)
variable "ativo" {
  description = "Se o projeto está ativo"
  type        = bool
  default     = true
}

# Tipo: list (lista)
variable "tags" {
  description = "Tags do projeto"
  type        = list(string)
  default     = ["desenvolvimento", "terraform", "iac"]
}

# Tipo: map (mapa/dicionário)
variable "config" {
  description = "Configurações do projeto"
  type        = map(string)
  default = {
    ambiente = "dev"
    regiao   = "us-east-1"
    timezone = "UTC"
  }
}


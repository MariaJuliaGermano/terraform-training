variable "nome" {
  description = "Nome da aplicação"
  type        = string
}

variable "ambiente" {
  description = "Ambiente de execução"
  type        = string
}

variable "porta" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
}

variable "ativo" {
  description = "Se a aplicação está ativa"
  type        = bool
  default     = true
}

variable "diretorio" {
  description = "Diretório onde criar os arquivos"
  type        = string
}


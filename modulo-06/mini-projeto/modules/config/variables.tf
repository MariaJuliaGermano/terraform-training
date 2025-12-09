variable "nome" {
  description = "Nome da aplicação"
  type        = string
}

variable "ambiente" {
  description = "Ambiente de execução"
  type        = string
}

variable "versao" {
  description = "Versão da aplicação"
  type        = string
  default     = "1.0.0"
}

variable "diretorio" {
  description = "Diretório onde criar os arquivos"
  type        = string
}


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
  description = "Diretório onde criar o arquivo"
  type        = string
}

variable "estrutura" {
  description = "Lista de itens da estrutura"
  type        = list(string)
  default     = []
}

variable "notas" {
  description = "Notas adicionais"
  type        = string
  default     = "Nenhuma nota adicional."
}


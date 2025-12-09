variable "nome_projeto" {
  description = "Nome do projeto web que será criado"
  type        = string
  default     = "meu-projeto-web"
  
  validation {
    condition     = length(var.nome_projeto) > 0
    error_message = "O nome do projeto não pode ser vazio."
  }
}


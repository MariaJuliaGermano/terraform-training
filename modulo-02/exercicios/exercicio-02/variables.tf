variable "nome_usuario" {
  description = "Nome do usuário"
  type        = string
  default     = "João Silva"
}

variable "idade" {
  description = "Idade do usuário"
  type        = number
  default     = 30
}

variable "salario" {
  description = "Salário mensal"
  type        = number
  default     = 5000
}

variable "projetos" {
  description = "Lista de projetos"
  type        = list(string)
  default     = ["Projeto A", "Projeto B", "Projeto C"]
}


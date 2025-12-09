variable "dados_brutos" {
  description = "Dados brutos para processamento"
  type        = string
  default     = "nome:João,idade:30,cidade:São Paulo,profissao:Desenvolvedor"
}

variable "lista_numeros" {
  description = "Lista de números"
  type        = list(number)
  default     = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
}

variable "configuracao" {
  description = "Configuração como map"
  type        = map(string)
  default = {
    app_name    = "Minha Aplicação"
    environment = "production"
    version     = "1.0.0"
    region      = "us-east-1"
  }
}

variable "texto_para_processar" {
  description = "Texto para manipular"
  type        = string
  default     = "  Terraform é INCRÍVEL para IaC!  "
}


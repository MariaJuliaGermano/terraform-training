variable "ambientes" {
  description = "Mapa de ambientes e suas configurações"
  type = map(object({
    descricao = string
    ativo     = bool
  }))
  default = {
    dev = {
      descricao = "Desenvolvimento"
      ativo     = true
    }
    staging = {
      descricao = "Staging"
      ativo     = true
    }
    prod = {
      descricao = "Produção"
      ativo     = false
    }
  }
}


variable "ambientes" {
  description = "Configurações para cada ambiente"
  type = map(object({
    descricao     = string
    porta_api     = number
    timeout       = number
    max_usuarios  = number
    debug_enabled = bool
  }))
  default = {
    dev = {
      descricao     = "Ambiente de Desenvolvimento"
      porta_api     = 3000
      timeout       = 30
      max_usuarios  = 10
      debug_enabled = true
    }
    staging = {
      descricao     = "Ambiente de Staging"
      porta_api     = 3001
      timeout       = 60
      max_usuarios  = 50
      debug_enabled = false
    }
    prod = {
      descricao     = "Ambiente de Produção"
      porta_api     = 8080
      timeout       = 120
      max_usuarios  = 1000
      debug_enabled = false
    }
  }
}


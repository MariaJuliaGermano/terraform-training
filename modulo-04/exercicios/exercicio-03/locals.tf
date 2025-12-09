locals {
  nome_projeto = "meu-projeto"
  versao       = "1.0.0"
  ambiente     = "dev"
  
  # Valores calculados
  nome_completo = "${local.nome_projeto}-${local.ambiente}-${local.versao}"
  timestamp     = timestamp()
  
  # Configurações baseadas em ambiente
  configs = {
    dev = {
      porta    = 3000
      debug     = true
      replicas  = 1
    }
    prod = {
      porta    = 8080
      debug     = false
      replicas  = 3
    }
  }
  
  config_atual = local.configs[local.ambiente]
}


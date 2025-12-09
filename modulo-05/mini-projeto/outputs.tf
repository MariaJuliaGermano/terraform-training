output "estrutura_completa" {
  description = "Estrutura completa da infraestrutura"
  value = {
    config = {
      base     = local_file.config_base.filename
      ambiente = local_file.config_ambiente.filename
    }
    aplicacoes = {
      app1 = local_file.app1.filename
      app2 = local_file.app2.filename
    }
    dados = local_file.dados.filename
    docs  = local_file.documentacao.filename
  }
}

output "total_recursos" {
  description = "Total de recursos criados"
  value       = 6
}

output "comandos_uteis" {
  description = "Comandos úteis para gerenciar o state"
  value = {
    listar_recursos = "terraform state list"
    mostrar_recurso = "terraform state show local_file.config_base"
    mover_recurso   = "terraform state mv local_file.antigo local_file.novo"
    remover_recurso = "terraform state rm local_file.recurso"
    mostrar_state   = "terraform show"
  }
}


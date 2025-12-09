# Módulo: Docs
# Gerencia documentação

resource "local_file" "readme" {
  filename = "${var.diretorio}/README.md"
  content  = <<-EOT
# ${upper(var.nome)}

Documentação da aplicação ${var.nome}.

## Informações

- **Ambiente**: ${var.ambiente}
- **Versão**: ${var.versao}
- **Criado em**: ${timestamp()}

## Estrutura

${join("\n", [for item in var.estrutura : "- ${item}"])}

## Notas

${var.notas}
  EOT
}


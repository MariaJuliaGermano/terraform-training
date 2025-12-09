# Módulo: Docs

Este módulo gerencia documentação.

## Uso

```hcl
module "docs" {
  source = "./modules/docs"
  
  nome     = "minha-app"
  ambiente = "dev"
  versao   = "1.0.0"
  diretorio = "docs"
  estrutura = ["config", "app", "docs"]
  notas = "Projeto de exemplo"
}
```

## Variáveis

- `nome`: Nome da aplicação
- `ambiente`: Ambiente
- `versao`: Versão (padrão: "1.0.0")
- `diretorio`: Diretório onde criar
- `estrutura`: Lista de itens (padrão: [])
- `notas`: Notas adicionais (padrão: "")

## Outputs

- `readme_file`: Arquivo README
- `diretorio`: Diretório criado


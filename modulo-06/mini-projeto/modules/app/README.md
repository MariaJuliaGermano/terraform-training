# Módulo: App

Este módulo gerencia arquivos de aplicação.

## Uso

```hcl
module "app" {
  source = "./modules/app"
  
  nome     = "minha-app"
  ambiente = "dev"
  porta    = 3000
  ativo    = true
  diretorio = "app"
}
```

## Variáveis

- `nome`: Nome da aplicação
- `ambiente`: Ambiente de execução
- `porta`: Porta (padrão: 8080)
- `ativo`: Se está ativa (padrão: true)
- `diretorio`: Diretório onde criar arquivos

## Outputs

- `app_file`: Arquivo principal
- `config_file`: Arquivo de configuração
- `diretorio`: Diretório criado


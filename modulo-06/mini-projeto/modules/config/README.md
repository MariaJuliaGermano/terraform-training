# Módulo: Config

Este módulo gerencia arquivos de configuração para aplicações.

## Uso

```hcl
module "config" {
  source = "./modules/config"
  
  nome     = "minha-app"
  ambiente = "dev"
  versao   = "1.0.0"
  diretorio = "app"
}
```

## Variáveis

- `nome`: Nome da aplicação
- `ambiente`: Ambiente de execução
- `versao`: Versão (padrão: "1.0.0")
- `diretorio`: Diretório onde criar arquivos

## Outputs

- `config_file`: Arquivo de configuração JSON
- `env_file`: Arquivo .env
- `diretorio`: Diretório criado


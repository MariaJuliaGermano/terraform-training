# Projeto Completo Modularizado

Este projeto demonstra um projeto Terraform completo e profissional usando módulos, seguindo todas as boas práticas.

## 📁 Estrutura

```
projeto-completo/
├── modules/
│   ├── config/     # Módulo de configuração
│   ├── app/         # Módulo de aplicação
│   └── docs/        # Módulo de documentação
├── main.tf          # Recursos principais
├── variables.tf     # Variáveis
├── outputs.tf       # Outputs
├── providers.tf     # Providers
├── locals.tf        # Locals
└── README.md        # Esta documentação
```

## 🚀 Como Usar

### 1. Configure Variáveis

Crie um arquivo `terraform.tfvars`:

```hcl
app_name    = "minha-aplicacao"
environment = "dev"
app_version = "1.0.0"
app_port    = 3000
app_active  = true
```

### 2. Inicialize

```bash
terraform init
```

### 3. Planeje

```bash
terraform plan
```

### 4. Aplique

```bash
terraform apply
```

### 5. Veja Outputs

```bash
terraform output
```

## 📦 Módulos

### Módulo: Config

Gerencia arquivos de configuração (JSON e .env).

### Módulo: App

Gerencia arquivos de aplicação.

### Módulo: Docs

Gerencia documentação (README.md).

## 📝 Variáveis

- `app_name`: Nome da aplicação (obrigatório)
- `environment`: Ambiente - dev, staging ou prod (obrigatório)
- `app_version`: Versão (padrão: "1.0.0")
- `app_port`: Porta (padrão: 8080)
- `app_active`: Se está ativa (padrão: true)

## 📤 Outputs

- `app_id`: ID completo da aplicação
- `config`: Informações do módulo config
- `app`: Informações do módulo app
- `docs`: Informações do módulo docs
- `summary`: Resumo completo

## 🎓 Boas Práticas Aplicadas

✅ Módulos reutilizáveis
✅ Separação de código por função
✅ Documentação completa
✅ Nomenclatura consistente
✅ Validação de variáveis
✅ Organização profissional

## 📚 Próximos Passos

- Adicione mais módulos
- Crie módulos para diferentes ambientes
- Adicione CI/CD
- Publique módulos no Registry

---

**Projeto criado seguindo todas as boas práticas de Terraform!** 🎉

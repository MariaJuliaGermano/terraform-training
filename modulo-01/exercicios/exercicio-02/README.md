# Exercício 2: Executar terraform init e Entender o Processo

## 🎯 Objetivo

Neste exercício, você vai:
- Executar `terraform init` pela primeira vez
- Entender o que acontece durante a inicialização
- Explorar os arquivos criados pelo Terraform
- Entender o conceito de providers e plugins

## 📚 Conceitos Ensinados

- Comando `terraform init`
- Diretório `.terraform` e seu conteúdo
- Download de providers
- Arquivo de lock (`.terraform.lock.hcl`)

## 🔧 O Que Você Vai Fazer

1. Preparar um arquivo Terraform com um provider
2. Executar `terraform init`
3. Explorar os arquivos criados
4. Entender o processo de inicialização

## 📝 Passo a Passo

### Passo 1: Preparar o Arquivo

Use o arquivo `main.tf` fornecido ou crie um novo com:

```hcl
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "local" {
  # Provider local não precisa de configuração
}
```

### Passo 2: Executar terraform init

No terminal, execute:

```bash
terraform init
```

**O que esperar:**

Você verá uma saída similar a:

```
Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/local versions matching "~> 2.4"...
- Installing hashicorp/local v2.4.0...
- Installed hashicorp/local v2.4.0 (signed by HashiCorp)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory.
```

### Passo 3: Explorar Arquivos Criados

Após o `init`, o Terraform cria:

1. **Diretório `.terraform/`**: Contém os providers baixados
2. **Arquivo `.terraform.lock.hcl`**: Lock file com versões exatas dos providers

**Explore o diretório `.terraform/`:**

```bash
# Windows PowerShell
Get-ChildItem -Path .terraform -Recurse

# Linux/Mac
ls -la .terraform/
```

**O que você verá:**
- `providers/`: Diretório com os providers baixados
- `modules/`: (vazio por enquanto, usado para módulos)

### Passo 4: Entender o Lock File

Abra o arquivo `.terraform.lock.hcl`:

```hcl
# This file is maintained automatically by "terraform init".
# Manual edits may be lost in future updates.

provider "registry.terraform.io/hashicorp/local" {
  version     = "2.4.0"
  constraints = "~> 2.4"
  hashes = [
    "h1:7y8CXQKtfyvrMCSW+PCsSAPxv6PceVHfFe5H+fiOleY=",
    # ... mais hashes
  ]
}
```

**O que é isso?**
- Garante que todos na equipe usem as mesmas versões
- Deve ser commitado no Git
- Evita problemas de compatibilidade

## ✅ Verificação

Você completou o exercício quando:
- [ ] `terraform init` executou com sucesso
- [ ] O diretório `.terraform/` foi criado
- [ ] O arquivo `.terraform.lock.hcl` foi criado
- [ ] Você entende o que cada arquivo faz

## 💡 Dicas

- **Re-executar init**: Se mudar providers, execute `terraform init` novamente
- **Git**: Adicione `.terraform/` ao `.gitignore`, mas **não** ignore `.terraform.lock.hcl`
- **Velocidade**: O init pode ser lento na primeira vez (baixa providers)

## 🐛 Problemas Comuns

**Erro: "Failed to query available provider packages"**
- Solução: Verifique sua conexão com a internet. O Terraform precisa baixar providers.

**Erro: "Provider requirements are not satisfied"**
- Solução: Verifique se a versão do provider está correta no `required_providers`.

## 🔍 O Que Aconteceu?

1. **Terraform leu** seu arquivo `main.tf`
2. **Identificou** que precisa do provider `local`
3. **Baixou** o provider da internet (registry.terraform.io)
4. **Instalou** o provider no diretório `.terraform/`
5. **Criou** o lock file para garantir consistência

## 🚀 Desafio Extra (Opcional)

1. Tente adicionar outro provider (ex: `random`) e execute `terraform init` novamente
2. Compare o `.terraform.lock.hcl` antes e depois
3. Execute `terraform init -upgrade` e veja o que acontece


# Exercício 3: Criar Seu Primeiro Recurso (Arquivo Local)

## 🎯 Objetivo

Neste exercício, você vai:
- Criar seu primeiro resource do Terraform
- Entender a sintaxe de um resource
- Executar `terraform plan` para ver o que será criado
- Executar `terraform apply` para criar o recurso
- Ver o arquivo sendo criado de verdade!

## 📚 Conceitos Ensinados

- Sintaxe de `resource`
- Bloco `resource` com tipo, nome e configuração
- Comando `terraform plan`
- Comando `terraform apply`
- Arquivo de state (`terraform.tfstate`)

## 🔧 O Que Você Vai Fazer

1. Adicionar um resource para criar um arquivo
2. Executar `terraform plan` para ver o plano
3. Executar `terraform apply` para criar o arquivo
4. Verificar que o arquivo foi criado

## 📝 Passo a Passo

### Passo 1: Adicionar o Resource

Adicione o seguinte código ao arquivo `main.tf`:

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

# RESOURCE: Define um recurso que você quer criar e gerenciar
# Sintaxe: resource "TIPO_DO_PROVIDER" "NOME_UNICO" { ... }
resource "local_file" "meu_primeiro_arquivo" {
  # filename: caminho e nome do arquivo que será criado
  filename = "ola_terraform.txt"
  
  # content: conteúdo que será escrito no arquivo
  content = "Olá, Terraform! Este é meu primeiro recurso criado com IaC!"
}
```

**Explicação linha por linha:**

- `resource`: Palavra-chave que define um recurso
- `"local_file"`: Tipo do recurso (do provider local)
- `"meu_primeiro_arquivo"`: Nome lógico do recurso (você escolhe)
- `filename`: Atributo que define onde o arquivo será criado
- `content`: Atributo que define o conteúdo do arquivo

### Passo 2: Executar terraform plan

Antes de criar, vamos ver o que será feito:

```bash
terraform plan
```

**O que esperar:**

```
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # local_file.meu_primeiro_arquivo
  + resource "local_file" "meu_primeiro_arquivo" {
      + content              = "Olá, Terraform! Este é meu primeiro recurso criado com IaC!"
      + content_base64sha256 = (known after apply)
      + content_base64sha512 = (known after apply)
      + content_md5          = (known after apply)
      + content_sha1         = (known after apply)
      + content_sha256       = (known após apply)
      + content_sha512       = (known after apply)
      + directory_permission = "0777"
      + file_permission      = "0777"
      + filename             = "ola_terraform.txt"
      + id                   = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

**O que isso significa?**
- `+ create`: Um novo recurso será criado
- `Plan: 1 to add`: Um recurso será adicionado
- Os atributos mostram o que será criado

### Passo 3: Executar terraform apply

Agora vamos criar o arquivo de verdade:

```bash
terraform apply
```

**O que esperar:**

O Terraform mostrará o plan novamente e perguntará:

```
Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value:
```

Digite `yes` e pressione Enter.

**Após confirmar:**

```
local_file.meu_primeiro_arquivo: Creating...
local_file.meu_primeiro_arquivo: Creation complete after 0s [id=...]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

### Passo 4: Verificar o Arquivo Criado

Verifique se o arquivo foi criado:

```bash
# Windows PowerShell
Get-Content ola_terraform.txt

# Linux/Mac
cat ola_terraform.txt
```

**O que você deve ver:**
```
Olá, Terraform! Este é meu primeiro recurso criado com IaC!
```

### Passo 5: Explorar o State

O Terraform criou um arquivo `terraform.tfstate`. Este arquivo contém o estado atual da sua infraestrutura.

**⚠️ IMPORTANTE:** Não edite este arquivo manualmente! O Terraform o gerencia automaticamente.

## ✅ Verificação

Você completou o exercício quando:
- [ ] O `terraform plan` mostrou que um arquivo será criado
- [ ] O `terraform apply` criou o arquivo com sucesso
- [ ] O arquivo `ola_terraform.txt` existe e tem o conteúdo correto
- [ ] O arquivo `terraform.tfstate` foi criado

## 💡 Conceitos Importantes

### Idempotência

Execute `terraform apply` novamente. O que acontece?

```
No changes. Your infrastructure matches the configuration.
```

**Isso é idempotência!** Executar múltiplas vezes produz o mesmo resultado. O Terraform vê que o arquivo já existe e está correto, então não faz nada.

### Plan vs Apply

- **Plan**: Mostra o que **será** feito (não faz nada)
- **Apply**: **Aplica** as mudanças de verdade

Sempre execute `plan` antes de `apply` em produção!

## 🐛 Problemas Comuns

**Erro: "Error: Invalid resource type"**
- Solução: Verifique se executou `terraform init` primeiro

**Erro: "Error: Missing required argument"**
- Solução: Verifique se todos os argumentos obrigatórios estão presentes (filename e content)

**Arquivo não foi criado**
- Solução: Verifique se confirmou com `yes` no apply

## 🚀 Desafio Extra (Opcional)

1. Modifique o conteúdo do arquivo no código e execute `terraform apply` novamente
2. Veja o que o `plan` mostra quando há mudanças
3. Crie um segundo arquivo com outro nome e conteúdo
4. Execute `terraform destroy` e veja o que acontece (⚠️ isso deleta os recursos!)


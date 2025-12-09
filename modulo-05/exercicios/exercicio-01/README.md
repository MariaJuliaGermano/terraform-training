# Exercício 1: Executar Ciclo Completo init → plan → apply

## 🎯 Objetivo

Neste exercício, você vai:
- Praticar o ciclo completo de trabalho com Terraform
- Entender cada etapa do processo
- Ver como o Terraform detecta mudanças
- Observar a idempotência do Terraform

## 📚 Conceitos Ensinados

- Comando `terraform init`
- Comando `terraform plan`
- Comando `terraform apply`
- Comando `terraform show`
- Comando `terraform fmt`
- Comando `terraform validate`
- Idempotência do Terraform

## 🔧 O Que Você Vai Fazer

1. Inicializar o diretório
2. Validar e formatar código
3. Criar um plano de execução
4. Aplicar as mudanças
5. Inspecionar o state
6. Modificar e ver mudanças

## 📝 Passo a Passo

### Passo 1: Preparar o Código

Use o arquivo `main.tf` fornecido ou crie um novo:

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
}

resource "local_file" "config" {
  filename = "config.txt"
  content  = "Configuração inicial"
}

resource "local_file" "readme" {
  filename = "README.md"
  content  = "Documentação do projeto"
}
```

### Passo 2: Validar o Código

Antes de executar, valide a sintaxe:

```bash
terraform validate
```

**O que esperar:**
- Se tudo estiver correto: `Success! The configuration is valid.`
- Se houver erro: mensagem indicando o problema

### Passo 3: Formatar o Código

Formate o código para estilo consistente:

```bash
terraform fmt
```

**O que faz**: Reformatar arquivos `.tf` no diretório atual.

### Passo 4: Inicializar o Terraform

```bash
terraform init
```

**O que acontece:**
- Baixa o provider `local`
- Cria diretório `.terraform/`
- Cria arquivo `.terraform.lock.hcl`

**Saída esperada:**
```
Initializing the backend...
Initializing provider plugins...
- Finding hashicorp/local versions matching "~> 2.4"...
- Installing hashicorp/local v2.4.0...
Terraform has been successfully initialized!
```

### Passo 5: Criar um Plano

Antes de aplicar, veja o que será feito:

```bash
terraform plan
```

**O que você verá:**
```
Terraform will perform the following actions:

  # local_file.config
  + resource "local_file" "config" {
      + content              = "Configuração inicial"
      + filename             = "config.txt"
      ...
    }

  # local_file.readme
  + resource "local_file" "readme" {
      + content              = "Documentação do projeto"
      + filename             = "README.md"
      ...
    }

Plan: 2 to add, 0 to change, 0 to destroy.
```

**Análise:**
- `+` significa que será criado
- `Plan: 2 to add` significa que 2 recursos serão adicionados

### Passo 6: Aplicar as Mudanças

Agora vamos criar os recursos:

```bash
terraform apply
```

**O que acontece:**
1. Terraform mostra o plan novamente
2. Pergunta: `Do you want to perform these actions?`
3. Digite `yes` e pressione Enter
4. Recursos são criados

**Saída esperada:**
```
local_file.config: Creating...
local_file.config: Creation complete after 0s
local_file.readme: Creating...
local_file.readme: Creation complete after 0s

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.
```

### Passo 7: Inspecionar o State

Veja o state atual:

```bash
terraform show
```

**O que você verá:**
- Detalhes completos de todos os recursos
- Atributos de cada recurso
- IDs e metadados

### Passo 8: Testar Idempotência

Execute `terraform apply` novamente:

```bash
terraform apply
```

**O que você verá:**
```
No changes. Your infrastructure matches the configuration.

This means that Terraform did not detect any differences between your
configuration and real-world resources, so there are no changes to apply.
```

**Isso é idempotência!** Executar múltiplas vezes produz o mesmo resultado.

### Passo 9: Modificar e Ver Mudanças

Modifique o arquivo `main.tf`:

```hcl
resource "local_file" "config" {
  filename = "config.txt"
  content  = "Configuração MODIFICADA"  # Mudou aqui
}
```

Agora execute `terraform plan` novamente:

```bash
terraform plan
```

**O que você verá:**
```
  # local_file.config will be updated in-place
  ~ resource "local_file" "config" {
      ~ content  = "Configuração inicial" -> "Configuração MODIFICADA"
        filename = "config.txt"
    }

Plan: 0 to add, 1 to change, 0 to destroy.
```

**Análise:**
- `~` significa que será modificado
- `Plan: 0 to add, 1 to change` significa que 1 recurso será modificado

Aplique a mudança:

```bash
terraform apply
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] `terraform validate` retorna sucesso
- [ ] `terraform fmt` formata o código
- [ ] `terraform init` baixa providers
- [ ] `terraform plan` mostra o que será feito
- [ ] `terraform apply` cria os recursos
- [ ] `terraform show` mostra o state
- [ ] Segundo `apply` mostra "No changes" (idempotência)
- [ ] Modificação é detectada no plan

## 💡 Conceitos Importantes

### Ordem de Execução Recomendada

1. **validate** - Verifica sintaxe
2. **fmt** - Formata código
3. **init** - Inicializa (se necessário)
4. **plan** - Revisa mudanças
5. **apply** - Aplica mudanças
6. **show** - Inspeciona state

### Idempotência

O Terraform é **idempotente**: executar múltiplas vezes produz o mesmo resultado. Se nada mudou, nada é feito.

## 🐛 Problemas Comuns

**Erro: "Backend initialization required"**
- Solução: Execute `terraform init` primeiro

**Erro no validate: "Missing required argument"**
- Solução: Verifique se todos os argumentos obrigatórios estão presentes

**Plan mostra mudanças inesperadas**
- Solução: Verifique se você modificou o código ou se há drift no state

## 🚀 Desafio Extra (Opcional)

1. Crie 5 recursos diferentes
2. Execute `terraform plan` e analise cada mudança
3. Aplique e veja a ordem de criação
4. Modifique 2 recursos e veja o plan
5. Use `terraform apply -auto-approve` para aplicar sem confirmação


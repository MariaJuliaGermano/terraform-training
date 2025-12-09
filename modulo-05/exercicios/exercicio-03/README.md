# Exercício 3: Usar Comandos de State para Gerenciar Recursos

## 🎯 Objetivo

Neste exercício, você vai:
- Usar comandos de state para gerenciar recursos
- Mover recursos no state (refatoração)
- Remover recursos do state
- Entender quando usar cada comando

## 📚 Conceitos Ensinados

- Comando `terraform state mv`
- Comando `terraform state rm`
- Refatoração de código sem recriar recursos
- Gerenciamento manual de state

## 🔧 O Que Você Vai Fazer

1. Criar recursos iniciais
2. Refatorar código (renomear resource)
3. Mover resource no state
4. Remover resource do state
5. Entender diferenças

## 📝 Passo a Passo

### Passo 1: Criar Recursos Iniciais

Crie `main.tf`:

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

resource "local_file" "config_antigo" {
  filename = "config.txt"
  content  = "Configuração inicial"
}

resource "local_file" "readme" {
  filename = "README.md"
  content  = "Documentação"
}
```

Execute:

```bash
terraform init
terraform apply
```

### Passo 2: Refatorar Código (Renomear Resource)

Agora vamos "refatorar" o código, renomeando o resource:

```hcl
# ANTES: resource "local_file" "config_antigo"
# DEPOIS: resource "local_file" "config" (nome melhor)

resource "local_file" "config" {
  filename = "config.txt"
  content  = "Configuração inicial"
}
```

**⚠️ PROBLEMA**: Se você simplesmente renomear no código e executar `terraform plan`, o Terraform vai:
- Destruir `local_file.config_antigo`
- Criar `local_file.config`

Isso recriaria o arquivo desnecessariamente!

### Passo 3: Mover Resource no State

Use `terraform state mv` para mover o resource no state:

```bash
terraform state mv local_file.config_antigo local_file.config
```

**O que isso faz:**
- Move o recurso de `config_antigo` para `config` no state
- O arquivo real não é modificado
- O Terraform agora gerencia com o novo nome

**Saída esperada:**
```
Move "local_file.config_antigo" to "local_file.config"
Successfully moved 1 object(s).
```

### Passo 4: Verificar com Plan

Agora execute `terraform plan`:

```bash
terraform plan
```

**O que você verá:**
```
No changes. Your infrastructure matches the configuration.
```

**Perfeito!** O Terraform reconhece que é o mesmo recurso, apenas com nome diferente.

### Passo 5: Remover Resource do State (Sem Destruir)

Vamos remover um recurso do state sem destruí-lo:

```bash
terraform state rm local_file.readme
```

**O que isso faz:**
- Remove `local_file.readme` do state
- O arquivo `README.md` **não é deletado** do sistema de arquivos
- O Terraform para de gerenciar esse arquivo

**Saída esperada:**
```
Removed local_file.readme
Successfully removed 1 resource(s) from the state.
```

### Passo 6: Verificar State

Liste os recursos no state:

```bash
terraform state list
```

**O que você verá:**
```
local_file.config
```

O `readme` não está mais na lista, mas o arquivo ainda existe no sistema de arquivos.

### Passo 7: Reimportar Resource (Opcional)

Se você quiser que o Terraform gerencie o arquivo novamente, pode adicionar o resource de volta ao código e usar `terraform import` (conceito avançado, não necessário para este exercício).

## ✅ Verificação

Você completou o exercício quando:
- [ ] Criou recursos iniciais
- [ ] Usou `terraform state mv` para refatorar
- [ ] Verificou que plan não mostra mudanças após mover
- [ ] Usou `terraform state rm` para remover do state
- [ ] Entendeu a diferença entre mover e remover

## 💡 Conceitos Importantes

### Quando Usar `terraform state mv`

Use quando você:
- Renomeia um resource no código
- Move um resource para um módulo
- Reorganiza a estrutura do código
- **Quer evitar recriar o recurso**

### Quando Usar `terraform state rm`

Use quando você:
- Quer parar de gerenciar um recurso
- Moveu um recurso para outro projeto
- **Não quer destruir o recurso real**

### ⚠️ Cuidados

- **Sempre faça backup** do state antes de usar comandos de state
- **Teste em ambiente de desenvolvimento** primeiro
- **Use `terraform plan`** após mover para verificar
- **Nunca edite o state manualmente**

## 🐛 Problemas Comuns

**Erro: "Resource not found" ao mover**
- Solução: Verifique o nome exato com `terraform state list`

**Recurso recriado após mover**
- Solução: Certifique-se de que os atributos são idênticos

**State inconsistente**
- Solução: Use `terraform refresh` para sincronizar

## 🚀 Desafio Extra (Opcional)

1. Crie 3 recursos
2. Renomeie todos usando `state mv`
3. Remova um do state
4. Verifique que o arquivo ainda existe
5. Adicione o resource de volta ao código e veja o que o plan mostra


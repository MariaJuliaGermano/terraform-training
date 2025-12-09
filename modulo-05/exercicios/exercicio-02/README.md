# Exercício 2: Inspecionar State e Entender Estrutura

## 🎯 Objetivo

Neste exercício, você vai:
- Aprender a inspecionar o Terraform State
- Entender a estrutura do arquivo de state
- Usar comandos de state para gerenciar recursos
- Ver como o state mapeia código para recursos reais

## 📚 Conceitos Ensinados

- Comando `terraform state list`
- Comando `terraform state show`
- Estrutura do arquivo `terraform.tfstate`
- Importância do state
- Comandos de gerenciamento de state

## 🔧 O Que Você Vai Fazer

1. Criar recursos para ter um state
2. Listar recursos no state
3. Inspecionar detalhes de recursos
4. Examinar o arquivo de state
5. Entender a estrutura do state

## 📝 Passo a Passo

### Passo 1: Criar Recursos

Use o arquivo `main.tf` fornecido e execute:

```bash
terraform init
terraform apply
```

Isso criará 2 arquivos e atualizará o state.

### Passo 2: Listar Recursos no State

Veja todos os recursos gerenciados pelo Terraform:

```bash
terraform state list
```

**O que você verá:**
```
local_file.arquivo1
local_file.arquivo2
```

**O que isso significa:**
- Lista todos os recursos no state atual
- Formato: `TIPO_PROVIDER.NOME_LOGICO`

### Passo 3: Inspecionar Recurso Específico

Veja detalhes de um recurso específico:

```bash
terraform state show local_file.arquivo1
```

**O que você verá:**
```
# local_file.arquivo1:
resource "local_file" "arquivo1" {
    content              = "Conteúdo 1"
    content_base64sha256 = "..."
    content_md5          = "..."
    filename             = "arquivo1.txt"
    id                   = "..."
}
```

**O que isso mostra:**
- Todos os atributos do recurso
- Valores atuais
- Metadados (hashes, IDs)

### Passo 4: Ver State Completo

Veja o state completo em formato legível:

```bash
terraform show
```

**O que você verá:**
- Todos os recursos
- Todas as dependências
- Estado completo da infraestrutura

### Passo 5: Ver State em JSON

Veja o state em formato JSON (mais fácil de processar):

```bash
terraform show -json
```

Ou salve em arquivo:

```bash
terraform show -json > state.json
```

### Passo 6: Examinar Arquivo de State

Abra o arquivo `terraform.tfstate` (se existir) em um editor de texto.

**⚠️ AVISO**: Não edite este arquivo manualmente!

**Estrutura típica do state:**
```json
{
  "version": 4,
  "terraform_version": "1.6.0",
  "resources": [
    {
      "mode": "managed",
      "type": "local_file",
      "name": "arquivo1",
      "provider": "provider[\"registry.terraform.io/hashicorp/local\"]",
      "instances": [
        {
          "attributes": {
            "content": "Conteúdo 1",
            "filename": "arquivo1.txt",
            ...
          }
        }
      ]
    }
  ]
}
```

### Passo 7: Entender Mapeamento

O state mapeia:
- **Código**: `resource "local_file" "arquivo1"`
- **Recurso Real**: Arquivo `arquivo1.txt` no sistema de arquivos
- **State**: Registro que conecta os dois

**Por que isso é importante:**
- Terraform sabe o que já foi criado
- Pode detectar mudanças
- Pode gerenciar dependências
- Evita recriar recursos existentes

## ✅ Verificação

Você completou o exercício quando:
- [ ] `terraform state list` mostra todos os recursos
- [ ] `terraform state show` mostra detalhes de recursos específicos
- [ ] `terraform show` mostra state completo
- [ ] Entende que o state mapeia código para recursos reais
- [ ] Sabe que não deve editar o state manualmente

## 💡 Conceitos Importantes

### State é a Fonte da Verdade

O Terraform confia no state para saber:
- O que existe
- O que precisa ser criado
- O que precisa ser modificado
- O que precisa ser destruído

### State vs Código

- **Código**: Estado desejado (o que você quer)
- **State**: Estado atual (o que existe)
- **Plan**: Diferença entre os dois

### Comandos de State

- `state list`: Lista recursos
- `state show`: Detalhes de um recurso
- `state mv`: Move recurso (refatoração)
- `state rm`: Remove do state (sem destruir)
- `state pull`: Baixa state
- `state push`: Envia state (avançado)

## 🐛 Problemas Comuns

**Erro: "No state file found"**
- Solução: Execute `terraform apply` primeiro para criar recursos

**State desatualizado**
- Solução: Execute `terraform refresh` (ou `terraform plan` faz isso automaticamente)

**State corrompido**
- Solução: Use backups ou recrie o state (último recurso)

## 🚀 Desafio Extra (Opcional)

1. Crie 5 recursos diferentes
2. Use `terraform state list` para listá-los
3. Use `terraform state show` para cada um
4. Exporte o state para JSON e analise
5. Conte quantos recursos existem usando `terraform state list | wc -l` (Linux/Mac)


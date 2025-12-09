# Exercício 2: Usar count para Criar Recursos Múltiplos

## 🎯 Objetivo

Neste exercício, você vai:
- Usar `count` para criar múltiplas instâncias de um resource
- Acessar recursos criados com `count`
- Trabalhar com `count.index`
- Entender quando usar `count` vs `for_each`

## 📚 Conceitos Ensinados

- Meta-argumento `count`
- Acesso a recursos com count: `resource[0]`, `resource[1]`
- Uso de `count.index`
- Limitações do `count`

## 🔧 O Que Você Vai Fazer

1. Criar múltiplos arquivos usando `count`
2. Usar `count.index` para diferenciar recursos
3. Criar um arquivo que referencia recursos criados com count
4. Trabalhar com listas de recursos

## 📝 Passo a Passo

### Passo 1: Criar Resources com count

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

# Criar 5 arquivos usando count
resource "local_file" "arquivos" {
  count    = 5
  filename = "arquivos/arquivo-${count.index}.txt"
  content  = <<-EOT
    Arquivo número ${count.index + 1} de 5
    Criado em: ${timestamp()}
    Índice: ${count.index}
  EOT
}

# Criar um arquivo índice que lista todos os arquivos
resource "local_file" "indice" {
  filename = "arquivos/INDICE.txt"
  content  = <<-EOT
    ====================================
    ÍNDICE DE ARQUIVOS
    ====================================
    
    Total de arquivos: ${length(local_file.arquivos)}
    
    Lista de arquivos:
    ${join("\n", [for i, arquivo in local_file.arquivos : "${i + 1}. ${arquivo.filename}"])}
    
    ====================================
  EOT
  
  depends_on = [local_file.arquivos]
}
```

### Passo 2: Executar Terraform

```bash
terraform init
terraform plan
```

**Observe no plan:**
- 5 instâncias de `local_file.arquivos` serão criadas
- 1 instância de `local_file.indice` será criada

```bash
terraform apply
```

### Passo 3: Verificar os Arquivos

```bash
# Windows PowerShell
Get-ChildItem arquivos/

# Linux/Mac
ls -la arquivos/
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Criou 5 arquivos usando `count = 5`
- [ ] Usou `count.index` para diferenciar os arquivos
- [ ] Acessou recursos com count usando `local_file.arquivos[0]`
- [ ] Criou um arquivo que referencia todos os recursos
- [ ] Todos os arquivos foram criados corretamente

## 💡 Conceitos Importantes

### Acessando Recursos com count

```hcl
# Acessar um recurso específico
local_file.arquivos[0]  # Primeiro arquivo
local_file.arquivos[1]  # Segundo arquivo

# Acessar atributo
local_file.arquivos[0].filename
local_file.arquivos[0].content

# Iterar sobre todos
[for arquivo in local_file.arquivos : arquivo.filename]
```

### count.index

- Começa em 0
- Útil para criar nomes únicos
- Pode ser usado em cálculos

## 🐛 Problemas Comuns

**Erro: "Invalid index"**
- Solução: Verifique se o índice existe (0 a count-1)

**Erro ao modificar count**
- Solução: Mudar count pode destruir e recriar recursos. Use `terraform plan` primeiro.

## 🚀 Desafio Extra (Opcional)

1. Crie 10 arquivos com count
2. Crie um arquivo que soma números de todos os arquivos
3. Use count com uma variável
4. Experimente mudar o valor de count e ver o que acontece


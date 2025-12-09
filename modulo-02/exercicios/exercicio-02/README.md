# Exercício 2: Criar Arquivos com Conteúdo Interpolado

## 🎯 Objetivo

Neste exercício, você vai:
- Aprender a usar interpolação de strings
- Trabalhar com expressões complexas
- Criar templates dinâmicos
- Usar heredoc para conteúdo multi-linha

## 📚 Conceitos Ensinados

- Interpolação de strings: `${}`
- Expressões aritméticas e lógicas
- Heredoc: `<<-EOT ... EOT`
- Concatenação de strings
- Formatação de strings

## 🔧 O Que Você Vai Fazer

1. Criar arquivos com conteúdo interpolado
2. Usar expressões para calcular valores
3. Trabalhar com templates multi-linha
4. Aplicar formatação de strings

## 📝 Passo a Passo

### Passo 1: Criar Variáveis

Crie `variables.tf`:

```hcl
variable "nome_usuario" {
  description = "Nome do usuário"
  type        = string
  default     = "João Silva"
}

variable "idade" {
  description = "Idade do usuário"
  type        = number
  default     = 30
}

variable "salario" {
  description = "Salário mensal"
  type        = number
  default     = 5000
}

variable "projetos" {
  description = "Lista de projetos"
  type        = list(string)
  default     = ["Projeto A", "Projeto B", "Projeto C"]
}
```

### Passo 2: Criar Arquivos com Interpolação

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

# Exemplo 1: Interpolação simples
resource "local_file" "perfil_usuario" {
  filename = "perfil.txt"
  content  = <<-EOT
    ====================================
    PERFIL DO USUÁRIO
    ====================================
    
    Nome: ${var.nome_usuario}
    Idade: ${var.idade} anos
    
    Próximo aniversário: ${var.idade + 1} anos
    
    Salário mensal: R$ ${var.salario}
    Salário anual: R$ ${var.salario * 12}
    
    ====================================
  EOT
}

# Exemplo 2: Interpolação com expressões condicionais
resource "local_file" "status_usuario" {
  filename = "status.txt"
  content  = <<-EOT
    Usuário: ${var.nome_usuario}
    
    Status: ${var.idade >= 18 ? "Maior de idade" : "Menor de idade"}
    Categoria: ${var.idade < 30 ? "Jovem" : var.idade < 60 ? "Adulto" : "Idoso"}
    
    Salário: ${var.salario > 10000 ? "Alto" : var.salario > 5000 ? "Médio" : "Baixo"}
  EOT
}

# Exemplo 3: Interpolação com listas
resource "local_file" "projetos_usuario" {
  filename = "projetos.txt"
  content  = <<-EOT
    Usuário: ${var.nome_usuario}
    
    Total de projetos: ${length(var.projetos)}
    
    Projetos:
    ${join("\n", [for i, projeto in var.projetos : "${i + 1}. ${projeto}"])}
    
    Primeiro projeto: ${length(var.projetos) > 0 ? var.projetos[0] : "Nenhum"}
    Último projeto: ${length(var.projetos) > 0 ? var.projetos[length(var.projetos) - 1] : "Nenhum"}
  EOT
}

# Exemplo 4: Interpolação com formatação
resource "local_file" "relatorio" {
  filename = "relatorio.txt"
  content  = <<-EOT
    ====================================
    RELATÓRIO GERAL
    ====================================
    
    Data de geração: ${formatdate("DD/MM/YYYY", timestamp())}
    
    Informações do Usuário:
    - Nome completo: ${upper(var.nome_usuario)}
    - Nome em minúsculas: ${lower(var.nome_usuario)}
    - Primeiro nome: ${split(" ", var.nome_usuario)[0]}
    
    Cálculos:
    - Salário por dia: R$ ${var.salario / 30}
    - Salário por hora (8h/dia): R$ ${var.salario / 30 / 8}
    
    ====================================
  EOT
}
```

### Passo 3: Executar Terraform

```bash
terraform init
terraform plan
terraform apply
```

### Passo 4: Verificar os Arquivos

```bash
# Windows PowerShell
Get-Content perfil.txt
Get-Content status.txt
Get-Content projetos.txt
Get-Content relatorio.txt

# Linux/Mac
cat perfil.txt
cat status.txt
cat projetos.txt
cat relatorio.txt
```

## ✅ Verificação

Você completou o exercício quando:
- [ ] Usou interpolação simples: `${var.nome}`
- [ ] Usou expressões aritméticas: `${var.valor * 2}`
- [ ] Usou expressões condicionais: `${condicao ? valor1 : valor2}`
- [ ] Trabalhou com listas em interpolação
- [ ] Usou funções como `upper()`, `lower()`, `split()`
- [ ] Criou conteúdo multi-linha com heredoc
- [ ] Todos os arquivos foram criados corretamente

## 💡 Conceitos Importantes

### Heredoc

```hcl
# Sintaxe: <<-IDENTIFICADOR ... IDENTIFICADOR
content = <<-EOT
  Linha 1
  Linha 2
  Linha 3
EOT
```

O `-` após `<<` remove indentação comum à esquerda.

### Expressões Condicionais Aninhadas

```hcl
# Múltiplas condições
${var.idade < 30 ? "Jovem" : var.idade < 60 ? "Adulto" : "Idoso"}
```

### Loops em Interpolação

```hcl
# For expression
[for i, item in var.lista : "${i + 1}. ${item}"]
```

## 🐛 Problemas Comuns

**Erro: "Invalid expression"**
- Solução: Verifique se todas as chaves `${}` estão fechadas corretamente

**Erro com divisão por zero**
- Solução: Adicione validação ou verificação antes de dividir

**Heredoc não funciona**
- Solução: Certifique-se de que o identificador de fechamento está exatamente igual ao de abertura

## 🚀 Desafio Extra (Opcional)

1. Crie um arquivo HTML usando interpolação
2. Use a função `format()` para criar strings formatadas
3. Crie um arquivo JSON usando `jsonencode()`
4. Use `templatefile()` para carregar um template externo
5. Crie um arquivo com tabela formatada usando interpolação


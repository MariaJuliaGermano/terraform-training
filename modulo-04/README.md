# Módulo 4: Variables, Outputs e Locals

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Parametrizar configurações com variables
- Expor informações com outputs
- Simplificar código com locals
- Validar inputs e usar valores padrão
- Trabalhar com arquivos .tfvars

## ⏱️ Tempo Estimado

3-4 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. Variables

**Variables** permitem parametrizar sua configuração Terraform.

#### Declaração de Variáveis

```hcl
variable "nome" {
  description = "Descrição da variável"
  type        = string
  default     = "valor padrão"
  
  validation {
    condition     = length(var.nome) > 0
    error_message = "O nome não pode ser vazio."
  }
}
```

#### Tipos de Variáveis

- Primitivos: `string`, `number`, `bool`
- Coleções: `list(type)`, `map(type)`, `set(type)`
- Complexos: `object({...})`, `tuple([...])`

#### Validação

```hcl
variable "porta" {
  type = number
  validation {
    condition     = var.porta > 0 && var.porta < 65536
    error_message = "A porta deve estar entre 1 e 65535."
  }
}
```

### 2. Outputs

**Outputs** expõem informações sobre sua infraestrutura.

```hcl
output "nome_output" {
  description = "Descrição do output"
  value       = local_file.exemplo.filename
  sensitive   = false
}
```

### 3. Locals

**Locals** são valores calculados que simplificam seu código.

```hcl
locals {
  nome_completo = "${var.primeiro_nome} ${var.ultimo_nome}"
  timestamp     = timestamp()
}
```

### 4. Arquivos .tfvars

Use arquivos `.tfvars` para fornecer valores de variáveis:

```hcl
# terraform.tfvars
nome_projeto = "meu-projeto"
ambiente     = "prod"
```

---

## 🏋️ Exercícios Práticos

1. **Exercício 1**: Criar variáveis com validação
2. **Exercício 2**: Usar outputs para expor informações
3. **Exercício 3**: Simplificar código com locals

---

## 🎯 Mini-Projeto

**Gerador de Configurações Parametrizadas**

Sistema que aceita diferentes parâmetros, valida inputs e gera configurações personalizadas.

---

## ✅ Checklist de Conhecimentos Adquiridos

- [ ] Declara variáveis com tipos e validações
- [ ] Usa outputs para expor informações
- [ ] Aplica locals para simplificar código
- [ ] Trabalha com arquivos .tfvars
- [ ] Valida inputs corretamente

---

## 📖 Próximos Passos

Após completar este módulo, você estará pronto para o **Módulo 5: Terraform State e Comandos Essenciais**.


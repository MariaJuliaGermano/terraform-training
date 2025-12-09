# Mini-Projeto: Criador de Estrutura de Diretórios de Projeto

## 🎯 Objetivo do Projeto

Criar um projeto Terraform que gera automaticamente a estrutura de diretórios para um projeto web moderno, incluindo pastas para código, documentação, testes, configurações, etc.

## 📚 Conceitos Aplicados

- Múltiplos resources
- Provider `local` com `local_file` e `local_directory`
- Organização de código
- Aplicação prática de tudo aprendido no módulo

## 🏗️ Estrutura que Será Criada

```
meu-projeto-web/
├── src/
│   ├── css/
│   ├── js/
│   └── images/
├── tests/
│   ├── unit/
│   └── integration/
├── docs/
├── config/
└── README.md
```

## 📝 Especificações

### Requisitos

1. **Criar estrutura de diretórios** usando `local_directory`
2. **Criar arquivos de configuração** usando `local_file`:
   - `README.md` com conteúdo básico
   - `.gitignore` com entradas comuns
   - `package.json` (se for projeto Node.js) ou arquivo de configuração similar
3. **Usar variáveis** para tornar o nome do projeto configurável
4. **Organizar código** em blocos lógicos

### Arquivos a Criar

1. **README.md**: Arquivo de documentação do projeto
2. **.gitignore**: Arquivo para ignorar arquivos no Git
3. **Estrutura de pastas**: Todas as pastas listadas acima

## 🚀 Passo a Passo

### Passo 1: Criar o Arquivo Principal

Crie um arquivo `main.tf` com a estrutura básica:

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
```

### Passo 2: Adicionar Variável para Nome do Projeto

Crie um arquivo `variables.tf`:

```hcl
variable "nome_projeto" {
  description = "Nome do projeto web"
  type        = string
  default     = "meu-projeto-web"
}
```

### Passo 3: Criar Diretórios

No `main.tf`, adicione os resources para criar diretórios:

```hcl
# Diretório raiz do projeto
resource "local_directory" "projeto" {
  path = var.nome_projeto
}

# Diretório src (código fonte)
resource "local_directory" "src" {
  path = "${var.nome_projeto}/src"
  depends_on = [local_directory.projeto]
}

# Continue criando os outros diretórios...
```

**Nota:** O provider `local` não tem `local_directory`. Vamos usar uma abordagem diferente!

### Solução Alternativa

Como o provider `local` não tem recurso para criar diretórios diretamente, vamos criar arquivos `.gitkeep` em cada diretório, o que força a criação das pastas:

```hcl
# Criar estrutura de diretórios usando arquivos .gitkeep
resource "local_file" "src_css" {
  filename = "${var.nome_projeto}/src/css/.gitkeep"
  content  = ""
}

resource "local_file" "src_js" {
  filename = "${var.nome_projeto}/src/js/.gitkeep"
  content  = ""
}

# Continue para todos os diretórios...
```

### Passo 4: Criar Arquivos de Configuração

```hcl
# README.md
resource "local_file" "readme" {
  filename = "${var.nome_projeto}/README.md"
  content  = <<-EOT
    # ${var.nome_projeto}
    
    Projeto web criado automaticamente com Terraform!
    
    ## Estrutura
    
    - src/: Código fonte
    - tests/: Testes
    - docs/: Documentação
    - config/: Arquivos de configuração
  EOT
}

# .gitignore
resource "local_file" "gitignore" {
  filename = "${var.nome_projeto}/.gitignore"
  content  = <<-EOT
    node_modules/
    .env
    *.log
    .terraform/
    terraform.tfstate
    terraform.tfstate.backup
  EOT
}
```

## ✅ Checklist de Implementação

- [ ] Arquivo `main.tf` criado com providers
- [ ] Arquivo `variables.tf` com variável para nome do projeto
- [ ] Todos os diretórios criados (usando arquivos .gitkeep)
- [ ] Arquivo README.md criado
- [ ] Arquivo .gitignore criado
- [ ] Código organizado e comentado
- [ ] `terraform init` executado com sucesso
- [ ] `terraform plan` mostra todos os recursos
- [ ] `terraform apply` cria toda a estrutura
- [ ] Estrutura de diretórios verificada manualmente

## 🎨 Melhorias Opcionais

1. **Adicionar mais arquivos de configuração:**
   - `package.json` (para projetos Node.js)
   - `.editorconfig`
   - `LICENSE`

2. **Criar templates diferentes:**
   - Projeto frontend
   - Projeto backend
   - Projeto fullstack

3. **Adicionar outputs:**
   - Mostrar caminho do projeto criado
   - Listar todos os arquivos criados

## 📊 Resultado Esperado

Após executar `terraform apply`, você deve ter:

```
meu-projeto-web/
├── src/
│   ├── css/
│   │   └── .gitkeep
│   ├── js/
│   │   └── .gitkeep
│   └── images/
│       └── .gitkeep
├── tests/
│   ├── unit/
│   │   └── .gitkeep
│   └── integration/
│       └── .gitkeep
├── docs/
│   └── .gitkeep
├── config/
│   └── .gitkeep
├── README.md
└── .gitignore
```

## 🚀 Como Executar

1. Certifique-se de estar no diretório do mini-projeto
2. Execute `terraform init`
3. Execute `terraform plan` para ver o que será criado
4. Execute `terraform apply` e confirme com `yes`
5. Verifique a estrutura criada
6. (Opcional) Execute `terraform destroy` para limpar

## 💡 Dicas

- Use `terraform fmt` para formatar o código
- Use `terraform validate` para verificar a sintaxe
- Comente seu código explicando cada seção
- Experimente modificar as variáveis e ver o resultado

## 🎓 O Que Você Aprendeu

Com este projeto, você praticou:
- ✅ Criação de múltiplos resources
- ✅ Uso de variáveis
- ✅ Organização de código em múltiplos arquivos
- ✅ Trabalho com conteúdo de arquivos (heredoc)
- ✅ Dependências entre recursos
- ✅ Ciclo completo: init → plan → apply

---

**Parabéns por completar o Módulo 1!** 🎉

Você está pronto para o Módulo 2: Fundamentos do HCL!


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

# ============================================
# ESTRUTURA DE DIRETÓRIOS
# ============================================
# Criamos os diretórios usando arquivos .gitkeep
# Isso força a criação das pastas mesmo que vazias

# Diretório raiz - src/
resource "local_file" "src_dir" {
  filename = "${var.nome_projeto}/src/.gitkeep"
  content  = ""
}

# src/css/
resource "local_file" "src_css" {
  filename = "${var.nome_projeto}/src/css/.gitkeep"
  content  = ""
  depends_on = [local_file.src_dir]
}

# src/js/
resource "local_file" "src_js" {
  filename = "${var.nome_projeto}/src/js/.gitkeep"
  content  = ""
  depends_on = [local_file.src_dir]
}

# src/images/
resource "local_file" "src_images" {
  filename = "${var.nome_projeto}/src/images/.gitkeep"
  content  = ""
  depends_on = [local_file.src_dir]
}

# tests/
resource "local_file" "tests_dir" {
  filename = "${var.nome_projeto}/tests/.gitkeep"
  content  = ""
}

# tests/unit/
resource "local_file" "tests_unit" {
  filename = "${var.nome_projeto}/tests/unit/.gitkeep"
  content  = ""
  depends_on = [local_file.tests_dir]
}

# tests/integration/
resource "local_file" "tests_integration" {
  filename = "${var.nome_projeto}/tests/integration/.gitkeep"
  content  = ""
  depends_on = [local_file.tests_dir]
}

# docs/
resource "local_file" "docs_dir" {
  filename = "${var.nome_projeto}/docs/.gitkeep"
  content  = ""
}

# config/
resource "local_file" "config_dir" {
  filename = "${var.nome_projeto}/config/.gitkeep"
  content  = ""
}

# ============================================
# ARQUIVOS DE CONFIGURAÇÃO
# ============================================

# README.md
resource "local_file" "readme" {
  filename = "${var.nome_projeto}/README.md"
  content  = <<-EOT
# ${var.nome_projeto}

Projeto web criado automaticamente com Terraform!

## 📁 Estrutura do Projeto

- **src/**: Código fonte da aplicação
  - `css/`: Estilos CSS
  - `js/`: Scripts JavaScript
  - `images/`: Imagens e assets
- **tests/**: Testes automatizados
  - `unit/`: Testes unitários
  - `integration/`: Testes de integração
- **docs/**: Documentação do projeto
- **config/**: Arquivos de configuração

## 🚀 Como Usar

Este projeto foi criado usando Terraform como demonstração de Infrastructure as Code.

## 📝 Notas

- Estrutura criada automaticamente com Terraform
- Infrastructure as Code (IaC)
  EOT
}

# .gitignore
resource "local_file" "gitignore" {
  filename = "${var.nome_projeto}/.gitignore"
  content  = <<-EOT
# Dependências
node_modules/
vendor/

# Variáveis de ambiente
.env
.env.local

# Logs
*.log
logs/

# Terraform
.terraform/
terraform.tfstate
terraform.tfstate.backup
.terraform.lock.hcl

# Sistema operacional
.DS_Store
Thumbs.db

# IDEs
.vscode/
.idea/
*.swp
*.swo
  EOT
}


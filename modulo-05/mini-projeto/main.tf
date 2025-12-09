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

# ============================================
# CAMADA 1: CONFIGURAÇÃO BASE
# ============================================

# Configuração base (sem dependências)
resource "local_file" "config_base" {
  filename = "infraestrutura/config/base.txt"
  content  = <<-EOT
    Configuração Base da Infraestrutura
    Versão: 1.0.0
    Criado em: ${timestamp()}
  EOT
}

# Configuração de ambiente (depende da base)
resource "local_file" "config_ambiente" {
  filename = "infraestrutura/config/ambiente.txt"
  content  = <<-EOT
    Ambiente: Desenvolvimento
    Baseado em: ${local_file.config_base.filename}
    
    Configurações:
    - Timeout: 30s
    - Retries: 3
    - Debug: true
  EOT
  
  depends_on = [local_file.config_base]
}

# ============================================
# CAMADA 2: APLICAÇÕES
# ============================================

# Aplicação 1 (depende da configuração)
resource "local_file" "app1" {
  filename = "infraestrutura/app/app1.txt"
  content  = <<-EOT
    Aplicação 1
    Configuração base: ${local_file.config_base.filename}
    Ambiente: ${local_file.config_ambiente.filename}
    
    Status: Ativa
    Porta: 3001
  EOT
  
  depends_on = [
    local_file.config_base,
    local_file.config_ambiente
  ]
}

# Aplicação 2 (depende da configuração)
resource "local_file" "app2" {
  filename = "infraestrutura/app/app2.txt"
  content  = <<-EOT
    Aplicação 2
    Configuração base: ${local_file.config_base.filename}
    Ambiente: ${local_file.config_ambiente.filename}
    
    Status: Ativa
    Porta: 3002
  EOT
  
  depends_on = [
    local_file.config_base,
    local_file.config_ambiente
  ]
}

# ============================================
# CAMADA 3: DADOS
# ============================================

# Arquivo de dados (depende das aplicações)
resource "local_file" "dados" {
  filename = "infraestrutura/data/dados.txt"
  content  = <<-EOT
    Dados da Infraestrutura
    
    Aplicações:
    - ${local_file.app1.filename}
    - ${local_file.app2.filename}
    
    Configuração:
    - ${local_file.config_base.filename}
    - ${local_file.config_ambiente.filename}
    
    Total de recursos: 5
  EOT
  
  depends_on = [
    local_file.app1,
    local_file.app2
  ]
}

# ============================================
# CAMADA 4: DOCUMENTAÇÃO
# ============================================

# Documentação consolidada (depende de tudo)
resource "local_file" "documentacao" {
  filename = "infraestrutura/docs/README.md"
  content  = <<-EOT
    # Infraestrutura Simulada
    
    Este projeto simula uma infraestrutura com múltiplas camadas e dependências.
    
    ## Estrutura
    
    ### Camada 1: Configuração
    - \`${local_file.config_base.filename}\`: Configuração base
    - \`${local_file.config_ambiente.filename}\`: Configuração de ambiente
    
    ### Camada 2: Aplicações
    - \`${local_file.app1.filename}\`: Aplicação 1
    - \`${local_file.app2.filename}\`: Aplicação 2
    
    ### Camada 3: Dados
    - \`${local_file.dados.filename}\`: Dados consolidados
    
    ### Camada 4: Documentação
    - \`${local_file.documentacao.filename}\`: Esta documentação
    
    ## Dependências
    
    ```
    config_base
      ├── config_ambiente
      │     ├── app1
      │     └── app2
      │           └── dados
      └── documentacao (depende de tudo)
    ```
    
    ## Gerenciamento
    
    Use os seguintes comandos para gerenciar esta infraestrutura:
    
    - \`terraform state list\`: Lista todos os recursos
    - \`terraform state show <recurso>\`: Mostra detalhes
    - \`terraform state mv <antigo> <novo>\`: Move recurso
    - \`terraform state rm <recurso>\`: Remove do state
    
    ---
    *Gerado automaticamente pelo Terraform*
  EOT
  
  depends_on = [
    local_file.config_base,
    local_file.config_ambiente,
    local_file.app1,
    local_file.app2,
    local_file.dados
  ]
}


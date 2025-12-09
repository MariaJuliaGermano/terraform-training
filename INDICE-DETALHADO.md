# 📚 Índice Detalhado do Treinamento Terraform

## 🎯 Visão Geral

Este treinamento foi projetado para levar você do zero ao nível intermediário em Terraform, usando **apenas providers gratuitos** (local, null, random, time). Todos os exercícios e projetos podem ser executados sem custos.

---

## 📖 Módulo 1: Introdução ao IaC e Terraform

### Objetivos
- Compreender o conceito de Infrastructure as Code
- Entender por que Terraform é uma escolha popular
- Conhecer a arquitetura básica do Terraform
- Instalar e configurar o ambiente
- Executar o primeiro código Terraform

### Conteúdo Teórico
1. **O que é Infrastructure as Code (IaC)?**
   - Analogia: Receita de bolo vs fazer manualmente
   - Benefícios: Versionamento, reprodutibilidade, colaboração
   - Tipos de IaC: Declarativo vs Imperativo

2. **Por que Terraform?**
   - Multi-cloud e agnóstico de provider
   - Estado declarativo
   - Ecossistema robusto
   - Comparação com outras ferramentas (Ansible, CloudFormation, Pulumi)

3. **Arquitetura do Terraform**
   - Providers: Conectores para serviços
   - Resources: Recursos que você cria/gerencia
   - State: Estado atual da infraestrutura
   - Plan: Plano de execução

4. **Instalação e Configuração**
   - Instalação no Windows/Linux/Mac
   - Verificação da instalação
   - Configuração inicial

### Exercícios Práticos
1. **Exercício 1:** Verificar instalação e versão do Terraform
2. **Exercício 2:** Criar primeiro arquivo `.tf` e executar `terraform init`
3. **Exercício 3:** Criar um arquivo local usando o provider `local`

### Mini-Projeto
**Criador de Estrutura de Diretórios de Projeto**
- Criar estrutura de diretórios para um projeto web
- Usar provider `local` para criar pastas
- Aplicar e verificar a criação

---

## 📖 Módulo 2: Fundamentos do HCL (HashiCorp Configuration Language)

### Objetivos
- Dominar a sintaxe básica do HCL
- Trabalhar com todos os tipos de dados
- Usar expressões e interpolações
- Organizar código com formatação adequada

### Conteúdo Teórico
1. **Sintaxe do HCL**
   - Blocos: `resource`, `variable`, `output`
   - Atributos: pares chave-valor
   - Valores: strings, números, booleanos, listas, maps

2. **Tipos de Dados**
   - Primitivos: string, number, bool
   - Coleções: list, map, set
   - Complexos: object, tuple

3. **Expressões e Interpolações**
   - Interpolação de strings: `"${var.nome}"`
   - Operadores aritméticos e lógicos
   - Funções built-in

4. **Formatação e Comentários**
   - Comentários de linha e bloco
   - Comando `terraform fmt`
   - Boas práticas de indentação

### Exercícios Práticos
1. **Exercício 1:** Trabalhar com diferentes tipos de dados
2. **Exercício 2:** Criar arquivos com conteúdo interpolado
3. **Exercício 3:** Usar funções do Terraform (upper, lower, join, etc.)

### Mini-Projeto
**Gerador de Arquivos de Configuração**
- Gerar arquivos JSON, YAML e propriedades
- Usar templates com interpolação
- Criar múltiplos arquivos com conteúdo dinâmico

---

## 📖 Módulo 3: Providers, Resources e Data Sources

### Objetivos
- Entender o conceito de providers
- Criar e gerenciar resources
- Usar data sources para consultar informações
- Trabalhar com dependências entre recursos

### Conteúdo Teórico
1. **Providers**
   - O que são e como funcionam
   - Providers locais: local, null, random, time
   - Configuração de providers
   - Versionamento de providers

2. **Resources**
   - Sintaxe de resource
   - Ciclo de vida: create, read, update, delete
   - Meta-argumentos: `depends_on`, `count`, `for_each`
   - Atributos de resource

3. **Data Sources**
   - Diferença entre resource e data source
   - Quando usar data sources
   - Consultando informações existentes

4. **Dependências**
   - Dependências implícitas
   - Dependências explícitas com `depends_on`
   - Ordem de criação

### Exercícios Práticos
1. **Exercício 1:** Criar múltiplos resources com dependências
2. **Exercício 2:** Usar `count` para criar recursos múltiplos
3. **Exercício 3:** Usar data sources para ler informações

### Mini-Projeto
**Sistema de Templates para Múltiplos Ambientes**
- Criar configurações para dev, staging e prod
- Usar `for_each` para gerenciar múltiplos ambientes
- Gerar arquivos de configuração específicos por ambiente

---

## 📖 Módulo 4: Variables, Outputs e Locals

### Objetivos
- Parametrizar configurações com variables
- Expor informações com outputs
- Simplificar código com locals
- Validar inputs e usar valores padrão

### Conteúdo Teórico
1. **Variables**
   - Declaração de variáveis
   - Tipos de variáveis
   - Valores padrão
   - Validação de variáveis
   - Arquivos `.tfvars`

2. **Outputs**
   - Declaração de outputs
   - Expondo informações
   - Outputs condicionais
   - Usando outputs em outros módulos

3. **Locals**
   - Quando usar locals
   - Calculando valores
   - Reutilização de expressões
   - Locals vs Variables

4. **Variáveis de Ambiente**
   - Usando `TF_VAR_*`
   - Prioridade de valores
   - Boas práticas

### Exercícios Práticos
1. **Exercício 1:** Criar variáveis com validação
2. **Exercício 2:** Usar outputs para expor informações
3. **Exercício 3:** Simplificar código com locals

### Mini-Projeto
**Gerador de Configurações Parametrizadas**
- Criar sistema que aceita diferentes parâmetros
- Validar inputs
- Gerar configurações personalizadas baseadas em variáveis
- Expor informações relevantes via outputs

---

## 📖 Módulo 5: Terraform State e Comandos Essenciais

### Objetivos
- Compreender a importância do Terraform State
- Dominar todos os comandos essenciais
- Entender o ciclo de vida do state
- Trabalhar com state de forma segura

### Conteúdo Teórico
1. **Terraform State**
   - O que é e por que é crítico
   - Arquivo `terraform.tfstate`
   - Mapeamento de recursos reais
   - State locking

2. **Comandos Essenciais**
   - `terraform init`: Inicialização
   - `terraform plan`: Visualizar mudanças
   - `terraform apply`: Aplicar mudanças
   - `terraform destroy`: Destruir recursos
   - `terraform fmt`: Formatação
   - `terraform validate`: Validação
   - `terraform show`: Inspecionar state

3. **Comandos de State**
   - `terraform state list`: Listar recursos
   - `terraform state show`: Detalhes de um recurso
   - `terraform state mv`: Mover recursos
   - `terraform state rm`: Remover do state

4. **Ciclo de Vida**
   - Fluxo completo: init → plan → apply
   - Refresh do state
   - Detecção de drift

### Exercícios Práticos
1. **Exercício 1:** Executar ciclo completo init → plan → apply
2. **Exercício 2:** Inspecionar state e entender sua estrutura
3. **Exercício 3:** Usar comandos de state para gerenciar recursos

### Mini-Projeto
**Simulador de Infraestrutura com Gerenciamento de State**
- Criar "infraestrutura" simulada (arquivos e diretórios)
- Gerenciar mudanças e atualizações
- Trabalhar com dependências complexas
- Praticar todos os comandos essenciais

---

## 📖 Módulo 6: Módulos do Terraform e Boas Práticas

### Objetivos
- Criar e usar módulos do Terraform
- Organizar código em estruturas modulares
- Aplicar boas práticas de IaC
- Implementar padrões profissionais

### Conteúdo Teórico
1. **Módulos do Terraform**
   - O que são módulos
   - Por que usar módulos
   - Módulos locais vs remotos
   - Estrutura de um módulo

2. **Criando Módulos**
   - Estrutura de diretórios
   - Variáveis de módulo
   - Outputs de módulo
   - Versionamento

3. **Usando Módulos**
   - Chamando módulos locais
   - Usando módulos do Terraform Registry
   - Passando variáveis
   - Usando outputs

4. **Boas Práticas**
   - Estrutura de diretórios recomendada
   - Nomenclatura consistente
   - Documentação de código
   - Versionamento e tags
   - Separação de ambientes
   - Uso de workspaces (conceito)

5. **Padrões Profissionais**
   - Organização de código
   - Reutilização
   - Manutenibilidade
   - Colaboração em equipe

### Exercícios Práticos
1. **Exercício 1:** Criar um módulo local reutilizável
2. **Exercício 2:** Usar módulo do Terraform Registry
3. **Exercício 3:** Organizar projeto seguindo boas práticas

### Mini-Projeto
**Projeto Completo Modularizado**
- Criar projeto com múltiplos módulos
- Organizar estrutura profissional
- Documentar código
- Aplicar todas as boas práticas aprendidas

---

## 📊 Progressão de Aprendizado

```
Módulo 1 → Fundamentos conceituais
    ↓
Módulo 2 → Sintaxe e linguagem
    ↓
Módulo 3 → Recursos e providers
    ↓
Módulo 4 → Parametrização
    ↓
Módulo 5 → Gerenciamento e comandos
    ↓
Módulo 6 → Organização e profissionalização
```

---

## ✅ Checklist de Conhecimentos por Módulo

### Módulo 1
- [ ] Entendo o que é IaC e seus benefícios
- [ ] Sei por que usar Terraform
- [ ] Compreendo a arquitetura básica
- [ ] Tenho Terraform instalado e funcionando
- [ ] Executei meu primeiro código Terraform

### Módulo 2
- [ ] Domino a sintaxe básica do HCL
- [ ] Trabalho com todos os tipos de dados
- [ ] Uso expressões e interpolações
- [ ] Formato código corretamente

### Módulo 3
- [ ] Entendo o conceito de providers
- [ ] Crio e gerencio resources
- [ ] Uso data sources quando necessário
- [ ] Trabalho com dependências entre recursos

### Módulo 4
- [ ] Parametrizo código com variables
- [ ] Exponho informações com outputs
- [ ] Simplifico código com locals
- [ ] Valido inputs e uso valores padrão

### Módulo 5
- [ ] Compreendo a importância do state
- [ ] Uso todos os comandos essenciais
- [ ] Gerencio state de forma segura
- [ ] Entendo o ciclo de vida completo

### Módulo 6
- [ ] Crio e uso módulos
- [ ] Organizo código profissionalmente
- [ ] Aplico boas práticas
- [ ] Documento meu código

---

## 🎓 Próximos Passos

Após completar este treinamento, você estará pronto para:
- Trabalhar com providers de cloud (AWS, Azure, GCP)
- Implementar infraestrutura real em projetos
- Colaborar em equipes usando Terraform
- Explorar tópicos avançados (workspaces, backends remotos, etc.)

---

**Pronto para começar?** 🚀


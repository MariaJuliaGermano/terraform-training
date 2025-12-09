# Módulo 5: Terraform State e Comandos Essenciais

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Compreender a importância crítica do Terraform State
- Dominar todos os comandos essenciais (init, plan, apply, destroy)
- Usar comandos auxiliares (fmt, validate, show)
- Entender o ciclo de vida completo do state
- Trabalhar com comandos de state para gerenciar recursos
- Entender state locking e colaboração

## ⏱️ Tempo Estimado

4-5 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. Terraform State - O Que É e Por Que É Crítico

**Terraform State** é um arquivo (ou conjunto de arquivos) que mantém o mapeamento entre os recursos definidos no seu código Terraform e os recursos reais que existem no mundo.

#### Analogia do Mundo Real

Imagine que você tem uma lista de compras (seu código Terraform) e um carrinho de compras (o state). O state é como um "checklist" que mostra:
- O que você já colocou no carrinho
- O que ainda precisa comprar
- O que mudou desde a última vez

#### Por Que o State É Crítico?

1. **Mapeamento de Recursos**: O Terraform precisa saber qual recurso no código corresponde a qual recurso real
2. **Detecção de Mudanças**: Compara o estado desejado (código) com o estado atual (state)
3. **Dependências**: Mantém informações sobre dependências entre recursos
4. **Performance**: Evita consultas desnecessárias à API do provider
5. **Colaboração**: Permite que múltiplas pessoas trabalhem na mesma infraestrutura

#### Estrutura do State

O arquivo `terraform.tfstate` contém:
- Versão do Terraform
- Lista de todos os recursos
- Atributos de cada recurso
- Dependências entre recursos
- Metadados do provider

**⚠️ IMPORTANTE**: Nunca edite o state manualmente! O Terraform o gerencia automaticamente.

### 2. Comandos Essenciais

#### terraform init

**O que faz**: Inicializa o diretório de trabalho do Terraform.

```bash
terraform init
```

**Quando usar**:
- Primeira vez em um diretório
- Após adicionar novos providers
- Após mudar configurações de backend

**O que acontece**:
- Baixa providers necessários
- Cria diretório `.terraform/`
- Cria arquivo `.terraform.lock.hcl`

#### terraform plan

**O que faz**: Cria um plano de execução mostrando o que será feito.

```bash
terraform plan
```

**Quando usar**: Sempre antes de `apply` para revisar mudanças.

**O que mostra**:
- `+` recursos que serão criados
- `-` recursos que serão destruídos
- `~` recursos que serão modificados
- `-/+` recursos que serão recriados

#### terraform apply

**O que faz**: Aplica as mudanças planejadas.

```bash
terraform apply
```

**Quando usar**: Quando você quer criar/modificar/destruir recursos.

**Opções úteis**:
- `-auto-approve`: Aplica sem pedir confirmação
- `-var="nome=valor"`: Passa variáveis na linha de comando
- `-var-file="arquivo.tfvars"`: Usa arquivo de variáveis

#### terraform destroy

**O que faz**: Destrói todos os recursos gerenciados pelo Terraform.

```bash
terraform destroy
```

**⚠️ CUIDADO**: Isso destrói TUDO! Use com precaução.

#### terraform fmt

**O que faz**: Formata arquivos Terraform para estilo consistente.

```bash
terraform fmt
terraform fmt -recursive  # Formata todos os arquivos recursivamente
```

**Quando usar**: Antes de commitar código.

#### terraform validate

**O que faz**: Valida a sintaxe e configuração do Terraform.

```bash
terraform validate
```

**Quando usar**: Para verificar erros de sintaxe antes de aplicar.

#### terraform show

**O que faz**: Mostra o state atual em formato legível.

```bash
terraform show
terraform show -json  # Formato JSON
```

**Quando usar**: Para inspecionar o state atual.

### 3. Comandos de State

#### terraform state list

**O que faz**: Lista todos os recursos no state.

```bash
terraform state list
```

**Exemplo de saída**:
```
local_file.arquivo1
local_file.arquivo2
local_file.arquivo3
```

#### terraform state show

**O que faz**: Mostra detalhes de um recurso específico.

```bash
terraform state show local_file.arquivo1
```

#### terraform state mv

**O que faz**: Move um recurso no state (útil para refatoração).

```bash
terraform state mv local_file.antigo local_file.novo
```

**Quando usar**: Quando você renomeia um resource no código mas não quer recriá-lo.

#### terraform state rm

**O que faz**: Remove um recurso do state sem destruí-lo.

```bash
terraform state rm local_file.arquivo1
```

**⚠️ CUIDADO**: O recurso real não é destruído, apenas removido do gerenciamento do Terraform.

#### terraform state pull

**O que faz**: Baixa o state e imprime em stdout.

```bash
terraform state pull > state.json
```

#### terraform state push

**O que faz**: Envia um state para o backend (uso avançado).

### 4. Ciclo de Vida do State

1. **Init**: Baixa providers, prepara ambiente
2. **Plan**: Lê state atual, compara com código, cria plano
3. **Apply**: Executa plano, atualiza state
4. **Refresh**: (automático) Atualiza state com estado real dos recursos

### 5. State Locking

Quando múltiplas pessoas trabalham juntas:
- O Terraform usa **state locking** para evitar conflitos
- Apenas uma pessoa pode modificar o state por vez
- State remoto (S3, etc.) gerencia locks automaticamente

### 6. State Remoto (Conceito)

Em produção, o state deve ser armazenado remotamente:
- **S3** (AWS)
- **Azure Storage**
- **Google Cloud Storage**
- **Terraform Cloud**

Isso permite:
- Colaboração em equipe
- State locking automático
- Backup e versionamento
- Segurança

**Nota**: Neste treinamento usamos state local, mas é importante saber que existe state remoto.

---

## 🏋️ Exercícios Práticos

1. **Exercício 1**: Executar ciclo completo init → plan → apply
2. **Exercício 2**: Inspecionar state e entender estrutura
3. **Exercício 3**: Usar comandos de state para gerenciar recursos

---

## 🎯 Mini-Projeto

**Simulador de Infraestrutura com Gerenciamento de State**

---

## ✅ Checklist

- [ ] Entende importância do state
- [ ] Usa todos os comandos essenciais
- [ ] Gerencia state corretamente
- [ ] Compreende ciclo de vida completo

---

## 📖 Próximos Passos

Após completar este módulo, você estará pronto para o **Módulo 6: Módulos e Boas Práticas**.


# Módulo 3: Providers, Resources e Data Sources

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Entender o conceito de providers e como funcionam
- Criar e gerenciar resources efetivamente
- Usar data sources para consultar informações
- Trabalhar com dependências entre recursos
- Aplicar meta-argumentos (depends_on, count, for_each)

## ⏱️ Tempo Estimado

4-5 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. Providers

**Providers** são plugins que permitem ao Terraform interagir com APIs de diferentes serviços ou plataformas.

#### Providers Locais (Gratuitos)

- **local**: Trabalha com arquivos e diretórios locais
- **null**: Recurso "vazio" útil para testes e triggers
- **random**: Gera valores aleatórios (strings, números, UUIDs)
- **time**: Trabalha com timestamps e delays

#### Configuração de Providers

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "local" {
  # Configurações do provider (se necessário)
}
```

### 2. Resources

**Resources** são os componentes de infraestrutura que você quer criar, modificar ou destruir.

#### Sintaxe de Resource

```hcl
resource "TIPO_PROVIDER" "NOME_LOGICO" {
  # Atributos do recurso
  atributo1 = "valor1"
  atributo2 = "valor2"
}
```

#### Ciclo de Vida de um Resource

1. **Create**: Criação inicial
2. **Read**: Leitura do estado atual
3. **Update**: Atualização quando há mudanças
4. **Delete**: Destruição do recurso

### 3. Data Sources

**Data Sources** permitem consultar informações de recursos que já existem, sem criá-los.

#### Diferença: Resource vs Data Source

- **Resource**: Cria/gerencia um recurso (`resource "local_file"`)
- **Data Source**: Consulta um recurso existente (`data "local_file"`)

#### Sintaxe de Data Source

```hcl
data "TIPO_PROVIDER" "NOME_LOGICO" {
  # Critérios de busca
  filtro = "valor"
}

# Usar o data source
resource "local_file" "exemplo" {
  content = data.local_file.exemplo.content
}
```

### 4. Dependências

#### Dependências Implícitas

O Terraform detecta automaticamente dependências quando você referencia um resource em outro:

```hcl
resource "local_file" "arquivo1" {
  filename = "arquivo1.txt"
  content  = "Conteúdo 1"
}

resource "local_file" "arquivo2" {
  filename = "arquivo2.txt"
  content  = local_file.arquivo1.content  # Dependência implícita
}
```

#### Dependências Explícitas (depends_on)

Use `depends_on` quando a dependência não é óbvia:

```hcl
resource "local_file" "arquivo2" {
  filename = "arquivo2.txt"
  content  = "Conteúdo"
  
  depends_on = [local_file.arquivo1]
}
```

### 5. Meta-argumentos

#### count

Cria múltiplas instâncias de um resource:

```hcl
resource "local_file" "arquivos" {
  count    = 3
  filename = "arquivo-${count.index}.txt"
  content  = "Conteúdo do arquivo ${count.index}"
}
```

#### for_each

Cria recursos baseados em um map ou set:

```hcl
resource "local_file" "arquivos" {
  for_each = toset(["arquivo1", "arquivo2", "arquivo3"])
  
  filename = "${each.key}.txt"
  content  = "Conteúdo de ${each.key}"
}
```

---

## 🏋️ Exercícios Práticos

Este módulo contém 3 exercícios práticos:

1. **Exercício 1**: Criar múltiplos resources com dependências
2. **Exercício 2**: Usar `count` para criar recursos múltiplos
3. **Exercício 3**: Usar data sources e `for_each`

---

## 🎯 Mini-Projeto

**Sistema de Templates para Múltiplos Ambientes**

Criar um sistema que gera configurações para diferentes ambientes (dev, staging, prod) usando `for_each` e templates dinâmicos.

---

## ✅ Checklist de Conhecimentos Adquiridos

Ao final deste módulo, verifique se você:

- [ ] Entende o que são providers e como configurá-los
- [ ] Sabe criar e gerenciar resources
- [ ] Compreende a diferença entre resource e data source
- [ ] Trabalha com dependências implícitas e explícitas
- [ ] Usa `count` para criar múltiplas instâncias
- [ ] Usa `for_each` para criar recursos dinâmicos
- [ ] Aplica `depends_on` quando necessário

---

## 📖 Próximos Passos

Após completar este módulo, você estará pronto para o **Módulo 4: Variables, Outputs e Locals**, onde aprenderá a parametrizar e organizar melhor seu código.


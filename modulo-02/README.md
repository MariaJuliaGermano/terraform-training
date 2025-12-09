# Módulo 2: Fundamentos do HCL (HashiCorp Configuration Language)

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Dominar a sintaxe básica do HCL
- Trabalhar com todos os tipos de dados do Terraform
- Usar expressões e interpolações efetivamente
- Aplicar funções built-in do Terraform
- Organizar código com formatação adequada

## ⏱️ Tempo Estimado

3-4 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. Sintaxe do HCL

**HCL (HashiCorp Configuration Language)** é a linguagem de configuração usada pelo Terraform. É uma linguagem declarativa projetada para ser legível tanto por humanos quanto por máquinas.

#### Estrutura Básica

O HCL é baseado em **blocos** e **atributos**:

```hcl
# BLOCO: tipo "nome_do_bloco" "identificador" {
bloco "tipo" "nome" {
  # ATRIBUTO: chave = valor
  atributo1 = "valor1"
  atributo2 = 42
  atributo3 = true
}
```

#### Componentes do HCL

1. **Blocos**: Estruturas que agrupam configurações relacionadas
   - `resource`, `variable`, `output`, `provider`, etc.

2. **Atributos**: Pares chave-valor dentro de blocos
   - `filename = "arquivo.txt"`
   - `count = 3`

3. **Valores**: Dados atribuídos aos atributos
   - Strings, números, booleanos, listas, maps, etc.

### 2. Tipos de Dados

#### Tipos Primitivos

**String (Texto)**
```hcl
nome = "João"
mensagem = "Olá, Terraform!"
caminho = "/usr/local/bin"
```

**Number (Número)**
```hcl
idade = 25
preco = 99.99
quantidade = 42
```

**Bool (Booleano)**
```hcl
ativo = true
desabilitado = false
```

#### Tipos de Coleção

**List (Lista)**
```hcl
# Lista de strings
frutas = ["maçã", "banana", "laranja"]

# Lista de números
numeros = [1, 2, 3, 4, 5]

# Lista mista (não recomendado, mas possível)
misturado = ["texto", 42, true]
```

**Map (Mapa/Dicionário)**
```hcl
# Map de strings
config = {
  nome = "meu-projeto"
  versao = "1.0.0"
  ambiente = "produção"
}

# Map aninhado
config_completa = {
  app = {
    nome = "minha-app"
    porta = 8080
  }
  db = {
    host = "localhost"
    porta = 5432
  }
}
```

**Set (Conjunto)**
```hcl
# Set: lista sem duplicatas e sem ordem
ids = toset(["id1", "id2", "id3"])
```

#### Tipos Complexos

**Object (Objeto)**
```hcl
# Define estrutura específica
variable "usuario" {
  type = object({
    nome  = string
    idade = number
    email = string
  })
}
```

**Tuple (Tupla)**
```hcl
# Lista com tipos específicos em ordem
variable "coordenadas" {
  type = tuple([string, number, number])
}
```

### 3. Expressões e Interpolações

#### Interpolação de Strings

Use `${}` para inserir valores de variáveis ou expressões em strings:

```hcl
# Interpolação simples
mensagem = "Olá, ${var.nome}!"

# Interpolação com expressões
caminho = "${var.diretorio}/${var.arquivo}.txt"

# Interpolação com funções
texto_upper = "Nome: ${upper(var.nome)}"
```

#### Operadores

**Aritméticos:**
```hcl
soma = 10 + 5          # 15
subtracao = 20 - 8     # 12
multiplicacao = 3 * 4  # 12
divisao = 15 / 3       # 5
modulo = 10 % 3        # 1
```

**Lógicos:**
```hcl
e = true && false       # false
ou = true || false      # true
nao = !true            # false
```

**Comparação:**
```hcl
igual = 5 == 5         # true
diferente = 5 != 3    # true
maior = 10 > 5        # true
menor = 3 < 7         # true
```

**Condicionais:**
```hcl
# Operador ternário
valor = var.ambiente == "prod" ? "produção" : "desenvolvimento"
```

### 4. Funções Built-in do Terraform

O Terraform oferece muitas funções úteis:

#### Manipulação de Strings

```hcl
# Converter para maiúsculas
upper("hello")           # "HELLO"

# Converter para minúsculas
lower("WORLD")           # "world"

# Substituir texto
replace("hello world", "world", "terraform")  # "hello terraform"

# Dividir string
split(",", "a,b,c")      # ["a", "b", "c"]

# Juntar lista em string
join("-", ["2024", "01", "15"])  # "2024-01-15"

# Formatar string
format("Olá, %s! Você tem %d anos.", "João", 25)
```

#### Trabalhando com Listas e Maps

```hcl
# Tamanho
length([1, 2, 3])       # 3

# Elemento específico
element(["a", "b", "c"], 1)  # "b" (índice começa em 0)

# Verificar se contém
contains(["a", "b"], "a")    # true

# Chaves de um map
keys({a=1, b=2})        # ["a", "b"]

# Valores de um map
values({a=1, b=2})      # [1, 2]

# Mesclar maps
merge({a=1}, {b=2})     # {a=1, b=2}
```

#### Conversão de Tipos

```hcl
# String para número
tonumber("42")          # 42

# Número para string
tostring(42)            # "42"

# Lista para set
toset(["a", "b", "a"])  # ["a", "b"] (sem duplicatas)
```

#### Outras Funções Úteis

```hcl
# Data/hora atual
timestamp()             # "2024-01-15T10:30:00Z"

# Arquivo
file("caminho/arquivo.txt")  # Lê conteúdo do arquivo

# Template
templatefile("template.tpl", {variavel = "valor"})

# Coalesce (primeiro valor não-nulo)
coalesce("", "fallback")  # "fallback"
```

### 5. Formatação e Comentários

#### Comentários

```hcl
# Comentário de linha única

/*
  Comentário
  de múltiplas
  linhas
*/

# Comentário inline
nome = "valor"  # Explicação do atributo
```

#### Formatação

O Terraform tem um formatador automático:

```bash
terraform fmt
```

**Boas práticas:**
- Use indentação consistente (2 espaços)
- Quebre linhas longas
- Agrupe atributos relacionados
- Use `terraform fmt` antes de commitar

---

## 🏋️ Exercícios Práticos

Este módulo contém 3 exercícios práticos:

1. **Exercício 1**: Trabalhar com diferentes tipos de dados
2. **Exercício 2**: Criar arquivos com conteúdo interpolado
3. **Exercício 3**: Usar funções do Terraform para manipular dados

---

## 🎯 Mini-Projeto

**Gerador de Arquivos de Configuração**

Você criará um projeto que gera automaticamente arquivos de configuração em diferentes formatos (JSON, YAML, propriedades) usando templates e funções do Terraform.

---

## ✅ Checklist de Conhecimentos Adquiridos

Ao final deste módulo, verifique se você:

- [ ] Entende a sintaxe básica do HCL (blocos, atributos, valores)
- [ ] Conhece todos os tipos de dados primitivos
- [ ] Trabalha com listas e maps
- [ ] Usa interpolação de strings corretamente
- [ ] Aplica operadores aritméticos e lógicos
- [ ] Utiliza funções built-in do Terraform
- [ ] Formata código usando `terraform fmt`
- [ ] Escreve comentários claros e úteis

---

## 📖 Próximos Passos

Após completar este módulo, você estará pronto para o **Módulo 3: Providers, Resources e Data Sources**, onde aprenderá a criar e gerenciar recursos de infraestrutura.


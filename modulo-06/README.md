# Módulo 6: Módulos do Terraform e Boas Práticas

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Criar e usar módulos do Terraform
- Organizar código em estruturas modulares
- Aplicar boas práticas de IaC
- Implementar padrões profissionais
- Trabalhar com módulos do Terraform Registry
- Documentar código adequadamente

## ⏱️ Tempo Estimado

5-6 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. O Que São Módulos do Terraform?

**Módulos** são containers para múltiplos resources que são usados juntos. Eles permitem encapsular e reutilizar configurações.

#### Analogia do Mundo Real

Pense em módulos como **funções** em programação:
- Você escreve uma vez
- Reutiliza em vários lugares
- Facilita manutenção
- Torna o código mais limpo

#### Por Que Usar Módulos?

1. **Reutilização**: Escreva uma vez, use muitas vezes
2. **Organização**: Código mais limpo e organizado
3. **Manutenibilidade**: Mudanças em um lugar afetam todos os usos
4. **Colaboração**: Equipes podem trabalhar em módulos diferentes
5. **Testabilidade**: Teste módulos isoladamente

### 2. Tipos de Módulos

#### Módulos Locais

Módulos no mesmo diretório ou caminho relativo:

```hcl
module "exemplo" {
  source = "./modulo"
}
```

#### Módulos Remotos

Módulos de repositórios Git, Terraform Registry, etc.:

```hcl
module "exemplo" {
  source = "terraform-aws-modules/vpc/aws"
  version = "3.0.0"
}
```

### 3. Estrutura de um Módulo

Um módulo bem estruturado contém:

```
modulo/
├── main.tf          # Recursos principais
├── variables.tf      # Variáveis de entrada
├── outputs.tf        # Valores de saída
├── README.md         # Documentação
└── versions.tf       # Versões (opcional)
```

#### main.tf

Contém os resources do módulo:

```hcl
resource "local_file" "config" {
  filename = var.filename
  content  = var.content
}
```

#### variables.tf

Define as variáveis que o módulo aceita:

```hcl
variable "filename" {
  description = "Nome do arquivo"
  type        = string
}

variable "content" {
  description = "Conteúdo do arquivo"
  type        = string
}
```

#### outputs.tf

Expõe informações do módulo:

```hcl
output "arquivo_criado" {
  description = "Caminho do arquivo criado"
  value       = local_file.config.filename
}
```

### 4. Usando Módulos

#### Sintaxe Básica

```hcl
module "nome_do_modulo" {
  source = "./caminho/para/modulo"
  
  # Passar variáveis
  variavel1 = "valor1"
  variavel2 = "valor2"
}

# Usar outputs do módulo
output "resultado" {
  value = module.nome_do_modulo.output_do_modulo
}
```

#### Múltiplas Instâncias

Você pode criar múltiplas instâncias do mesmo módulo:

```hcl
module "app1" {
  source = "./modulo"
  nome   = "app1"
}

module "app2" {
  source = "./modulo"
  nome   = "app2"
}
```

### 5. Terraform Registry

O **Terraform Registry** é um repositório público de módulos:

- Módulos oficiais da HashiCorp
- Módulos da comunidade
- Módulos verificados
- Documentação automática

**Exemplo de uso:**
```hcl
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 3.0"
  
  name = "my-vpc"
  cidr = "10.0.0.0/16"
}
```

### 6. Boas Práticas de IaC

#### Estrutura de Diretórios

```
projeto/
├── modules/
│   ├── modulo1/
│   └── modulo2/
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

#### Nomenclatura

- **Consistente**: Use o mesmo padrão em todo o projeto
- **Descritiva**: Nomes que explicam o propósito
- **Convenções**: Siga convenções da comunidade

**Exemplos:**
- Resources: `local_file.config_app`
- Módulos: `module.app_config`
- Variáveis: `var.app_name`
- Outputs: `output.app_url`

#### Organização de Código

1. **Separe por função**: Cada arquivo tem um propósito
   - `main.tf`: Recursos principais
   - `variables.tf`: Todas as variáveis
   - `outputs.tf`: Todos os outputs
   - `providers.tf`: Configuração de providers

2. **Use locals**: Para valores calculados e reutilização

3. **Documente**: Comentários claros e README.md

#### Versionamento

- **Git**: Use controle de versão
- **Tags**: Marque versões importantes
- **Módulos**: Especifique versões de módulos

#### Segurança

- **Secrets**: Nunca commite secrets
- **State**: Use state remoto em produção
- **Variáveis sensíveis**: Marque como `sensitive = true`

#### Documentação

- **README.md**: Explique o propósito do projeto
- **Comentários**: Explique o "porquê", não o "o quê"
- **Exemplos**: Inclua exemplos de uso

### 7. Padrões Profissionais

#### Separação de Ambientes

```
environments/
├── dev/
│   ├── main.tf
│   └── terraform.tfvars
├── staging/
│   ├── main.tf
│   └── terraform.tfvars
└── prod/
    ├── main.tf
    └── terraform.tfvars
```

#### Workspaces (Conceito)

Workspaces permitem múltiplos states no mesmo diretório:

```bash
terraform workspace new dev
terraform workspace select dev
terraform apply
```

**Nota**: Em produção, prefira separar por diretórios.

#### CI/CD

- **Validação**: Execute `terraform validate` no CI
- **Formatação**: Execute `terraform fmt -check`
- **Plan**: Execute `terraform plan` antes de merge
- **Apply**: Automatize apply em ambientes específicos

---

## 🏋️ Exercícios Práticos

1. **Exercício 1**: Criar módulo local reutilizável
2. **Exercício 2**: Usar módulo do Terraform Registry
3. **Exercício 3**: Organizar projeto seguindo boas práticas

---

## 🎯 Mini-Projeto

**Projeto Completo Modularizado**

---

## ✅ Checklist

- [ ] Cria e usa módulos
- [ ] Organiza código profissionalmente
- [ ] Aplica boas práticas
- [ ] Documenta código

---

**Parabéns por completar o treinamento!** 🎉


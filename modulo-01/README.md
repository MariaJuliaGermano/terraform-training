# Módulo 1: Introdução ao IaC e Terraform

## 🎯 Objetivos de Aprendizado

Ao final deste módulo, você será capaz de:
- Compreender o conceito de Infrastructure as Code (IaC)
- Entender por que usar Terraform
- Conhecer a arquitetura básica do Terraform
- Instalar e configurar o Terraform
- Executar seu primeiro código Terraform

## ⏱️ Tempo Estimado

2-3 horas de estudo e prática

---

## 📚 Conteúdo Teórico

### 1. O que é Infrastructure as Code (IaC)?

**Infrastructure as Code (IaC)** é a prática de gerenciar e provisionar infraestrutura através de código, ao invés de processos manuais.

#### Analogia do Mundo Real

Imagine que você precisa fazer um bolo. Você tem duas opções:

1. **Método Manual (Tradicional):**
   - Você lembra da receita de cabeça
   - Cada vez que faz, pode esquecer algum ingrediente
   - Se outra pessoa fizer, pode sair diferente
   - Não há registro do que foi feito

2. **Método com Receita (IaC):**
   - Você escreve a receita em um papel (código)
   - Qualquer pessoa pode seguir a receita e obter o mesmo resultado
   - A receita pode ser versionada (guardada no Git)
   - Se algo der errado, você sabe exatamente o que foi feito

**IaC é como ter uma receita para sua infraestrutura!**

#### Benefícios do IaC

1. **Versionamento**: Seu código de infraestrutura pode ser versionado no Git, assim como código de aplicação
2. **Reprodutibilidade**: Mesmo código = mesma infraestrutura, sempre
3. **Colaboração**: Múltiplas pessoas podem trabalhar juntas
4. **Rastreabilidade**: Você sabe exatamente o que foi criado e quando
5. **Reversibilidade**: Pode desfazer mudanças facilmente
6. **Testabilidade**: Pode testar mudanças antes de aplicar

### 2. Por que Terraform?

**Terraform** é uma ferramenta de IaC criada pela HashiCorp que usa uma abordagem **declarativa**.

#### O que significa "Declarativo"?

Você **declara** o estado desejado da infraestrutura, e o Terraform descobre como chegar lá.

**Exemplo:**
```hcl
# Você declara: "Quero um arquivo chamado 'config.txt' com o conteúdo 'Hello World'"
resource "local_file" "config" {
  filename = "config.txt"
  content  = "Hello World"
}
```

O Terraform:
1. Verifica se o arquivo existe
2. Compara com o estado desejado
3. Cria ou atualiza conforme necessário

#### Vantagens do Terraform

- **Multi-cloud**: Funciona com AWS, Azure, GCP, e muitos outros
- **Estado Declarativo**: Você descreve o "que", não o "como"
- **Ecossistema Rico**: Muitos providers disponíveis
- **Idempotência**: Executar múltiplas vezes produz o mesmo resultado
- **Planejamento**: Você vê o que será feito antes de aplicar

### 3. Arquitetura do Terraform

O Terraform funciona com alguns conceitos fundamentais:

#### Providers
**Providers** são plugins que permitem ao Terraform interagir com diferentes serviços ou plataformas.

- `local`: Trabalha com arquivos e diretórios locais
- `null`: Recurso "vazio" útil para testes
- `random`: Gera valores aleatórios
- `time`: Trabalha com timestamps

#### Resources
**Resources** são os componentes de infraestrutura que você quer criar ou gerenciar.

Exemplo: um arquivo, um diretório, um servidor, um banco de dados.

#### State
**State** é um arquivo que mantém o mapeamento entre seus recursos no código e os recursos reais.

É como um "banco de dados" que o Terraform usa para saber:
- O que já foi criado
- Qual é o estado atual
- O que precisa ser mudado

#### Plan
**Plan** é uma pré-visualização das mudanças que o Terraform fará antes de aplicá-las.

### 4. Instalação do Terraform

#### Windows
1. Baixe o binário do site oficial: https://www.terraform.io/downloads
2. Extraia o arquivo ZIP
3. Adicione o diretório ao PATH do sistema
4. Verifique: `terraform version`

#### Linux/Mac
```bash
# Usando Homebrew (Mac)
brew install terraform

# Ou baixe manualmente e adicione ao PATH
```

#### Verificação
```bash
terraform version
```

Você deve ver algo como: `Terraform v1.x.x`

---

## 🏋️ Exercícios Práticos

Este módulo contém 3 exercícios práticos:

1. **Exercício 1**: Verificar instalação e criar primeiro arquivo Terraform
2. **Exercício 2**: Executar terraform init e entender o processo
3. **Exercício 3**: Criar seu primeiro recurso (arquivo local)

---

## 🎯 Mini-Projeto

**Criador de Estrutura de Diretórios de Projeto**

Você criará um projeto Terraform que gera automaticamente a estrutura de diretórios para um projeto web, incluindo pastas para código, documentação, testes, etc.

---

## ✅ Checklist de Conhecimentos Adquiridos

Ao final deste módulo, verifique se você:

- [ ] Entende o que é IaC e seus benefícios
- [ ] Sabe por que Terraform é uma boa escolha
- [ ] Compreende os conceitos básicos: providers, resources, state
- [ ] Tem Terraform instalado e funcionando
- [ ] Consegue executar `terraform init`
- [ ] Criou seu primeiro recurso com Terraform

---

## 📖 Próximos Passos

Após completar este módulo, você estará pronto para o **Módulo 2: Fundamentos do HCL**, onde aprenderá a sintaxe da linguagem de configuração do Terraform.


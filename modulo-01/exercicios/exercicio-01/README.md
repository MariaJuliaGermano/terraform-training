# Exercício 1: Verificar Instalação e Primeiro Arquivo Terraform

## 🎯 Objetivo

Neste exercício, você vai:
- Verificar se o Terraform está instalado corretamente
- Criar seu primeiro arquivo de configuração Terraform
- Entender a estrutura básica de um arquivo `.tf`

## 📚 Conceitos Ensinados

- Estrutura básica de um arquivo Terraform
- Bloco `terraform` para configuração
- Bloco `provider` para especificar providers
- Comando `terraform version`

## 🔧 O Que Você Vai Fazer

1. Verificar a instalação do Terraform
2. Criar um arquivo de configuração básico
3. Validar a sintaxe do arquivo

## 📝 Passo a Passo

### Passo 1: Verificar Instalação

Abra seu terminal e execute:

```bash
terraform version
```

**O que esperar:**
- Você deve ver a versão do Terraform instalada
- Se aparecer um erro, o Terraform não está no PATH

**Exemplo de saída:**
```
Terraform v1.6.0
on windows_amd64
```

### Passo 2: Criar Primeiro Arquivo

Crie um arquivo chamado `main.tf` neste diretório com o seguinte conteúdo:

```hcl
# Este é um comentário em Terraform
# Arquivos .tf contêm a configuração da infraestrutura

# Bloco terraform: configurações gerais do Terraform
terraform {
  # Especifica a versão mínima do Terraform necessária
  required_version = ">= 1.0"
  
  # Bloco de providers necessários
  required_providers {
    # Provider local: permite trabalhar com arquivos e diretórios locais
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"  # Versão 2.4.x (qualquer patch)
    }
  }
}

# Bloco provider: configura o provider local
provider "local" {
  # Não precisa de configuração adicional para o provider local
}
```

### Passo 3: Validar o Arquivo

Execute o comando para validar a sintaxe:

```bash
terraform validate
```

**O que esperar:**
- Se tudo estiver correto: `Success! The configuration is valid.`
- Se houver erro: mensagem indicando o problema

**Nota:** Você ainda não pode executar `terraform init` aqui porque não há recursos definidos. Isso é normal!

## ✅ Verificação

Você completou o exercício quando:
- [ ] O comando `terraform version` funciona
- [ ] O arquivo `main.tf` foi criado
- [ ] O comando `terraform validate` retorna sucesso

## 💡 Dicas

- **Comentários**: Use `#` para comentários de linha única
- **Formatação**: O Terraform tem um formatador automático (`terraform fmt`)
- **Extensões**: Arquivos Terraform usam a extensão `.tf`

## 🐛 Problemas Comuns

**Erro: "terraform: command not found"**
- Solução: O Terraform não está no PATH. Adicione o diretório onde está o executável ao PATH do sistema.

**Erro no validate: "Missing required argument"**
- Solução: Verifique se copiou todo o código corretamente, incluindo as chaves de fechamento.

## 🚀 Desafio Extra (Opcional)

Tente adicionar um comentário explicando o que cada bloco faz no arquivo `main.tf`.


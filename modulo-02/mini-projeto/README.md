# Mini-Projeto: Gerador de Arquivos de Configuração

## 🎯 Objetivo do Projeto

Criar um projeto Terraform que gera automaticamente arquivos de configuração em diferentes formatos (JSON, YAML, propriedades) usando templates, funções do Terraform e interpolação avançada.

## 📚 Conceitos Aplicados

- Uso avançado de funções do Terraform
- Interpolação complexa
- Geração de múltiplos formatos de arquivo
- Organização de código com variáveis
- Uso de `jsonencode()` e formatação manual

## 🏗️ O Que Será Criado

O projeto gerará:
1. Arquivo `config.json` - Configuração em formato JSON
2. Arquivo `config.yaml` - Configuração em formato YAML (simulado)
3. Arquivo `config.properties` - Configuração em formato Properties
4. Arquivo `config.env` - Variáveis de ambiente
5. Arquivo `README.md` - Documentação gerada automaticamente

## 📝 Especificações

### Requisitos

1. **Variáveis de entrada** para configurar a aplicação
2. **Geração de JSON** usando `jsonencode()`
3. **Geração de YAML** usando formatação manual
4. **Geração de Properties** usando formatação de chave=valor
5. **Geração de .env** para variáveis de ambiente
6. **Documentação automática** com todas as configurações

### Estrutura de Dados

O projeto deve aceitar:
- Nome da aplicação
- Versão
- Ambiente (dev, staging, prod)
- Configurações de banco de dados
- Configurações de API
- Lista de features habilitadas

## 🚀 Implementação

### Passo 1: Criar Variáveis

Crie `variables.tf` com todas as variáveis necessárias.

### Passo 2: Criar Resources

Crie `main.tf` com resources para cada tipo de arquivo.

### Passo 3: Usar Funções

Aplique funções do Terraform para formatar os dados corretamente.

## ✅ Checklist de Implementação

- [ ] Variáveis definidas para todas as configurações
- [ ] Arquivo JSON gerado usando `jsonencode()`
- [ ] Arquivo YAML gerado com formatação manual
- [ ] Arquivo Properties gerado
- [ ] Arquivo .env gerado
- [ ] README.md gerado automaticamente
- [ ] Código organizado e comentado
- [ ] `terraform apply` cria todos os arquivos corretamente

## 🎨 Melhorias Opcionais

1. Adicionar validação de variáveis
2. Criar templates diferentes por ambiente
3. Adicionar outputs mostrando os arquivos criados
4. Usar `templatefile()` para templates externos

## 📊 Resultado Esperado

Após executar `terraform apply`, você terá 5 arquivos de configuração em diferentes formatos, todos gerados automaticamente a partir das mesmas variáveis.

## 🚀 Como Executar

1. Configure as variáveis em `variables.tf` ou crie um arquivo `terraform.tfvars`
2. Execute `terraform init`
3. Execute `terraform plan` para ver o que será criado
4. Execute `terraform apply` e confirme
5. Verifique os arquivos gerados

## 💡 Dicas

- Use `jsonencode()` para JSON válido
- YAML precisa ser formatado manualmente (ou use templatefile)
- Properties é simples: `chave=valor`
- .env segue o mesmo padrão: `CHAVE=valor`

## 🎓 O Que Você Aprendeu

Com este projeto, você praticou:
- ✅ Geração de múltiplos formatos de arquivo
- ✅ Uso avançado de funções do Terraform
- ✅ Interpolação complexa
- ✅ Organização de código
- ✅ Trabalho com diferentes estruturas de dados

---

**Parabéns por completar o Módulo 2!** 🎉

Você está pronto para o Módulo 3: Providers, Resources e Data Sources!


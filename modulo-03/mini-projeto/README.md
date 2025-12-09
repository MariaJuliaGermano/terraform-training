# Mini-Projeto: Sistema de Templates para Múltiplos Ambientes

## 🎯 Objetivo do Projeto

Criar um sistema Terraform que gera automaticamente configurações para diferentes ambientes (dev, staging, prod) usando `for_each`, templates dinâmicos e providers `local`, `random` e `time`.

## 📚 Conceitos Aplicados

- `for_each` com maps
- Dependências entre recursos
- Providers `random` e `time`
- Templates dinâmicos
- Organização de código

## 🏗️ O Que Será Criado

Para cada ambiente (dev, staging, prod), o sistema criará:
1. Arquivo de configuração principal
2. Arquivo de variáveis de ambiente (.env)
3. Arquivo de secrets (com valores aleatórios)
4. Arquivo de documentação

## 📝 Especificações

### Estrutura de Dados

Cada ambiente terá:
- Nome do ambiente
- Configurações específicas (porta, timeout, etc.)
- Secrets gerados aleatoriamente
- Timestamp de criação

### Requisitos

1. Usar `for_each` para criar recursos por ambiente
2. Gerar valores aleatórios usando provider `random`
3. Usar provider `time` para timestamps
4. Criar dependências entre recursos
5. Organizar arquivos por ambiente

## ✅ Checklist de Implementação

- [ ] Variáveis definidas para ambientes
- [ ] Uso de `for_each` para criar recursos por ambiente
- [ ] Provider `random` para gerar secrets
- [ ] Provider `time` para timestamps
- [ ] Arquivos organizados por ambiente
- [ ] Documentação gerada automaticamente
- [ ] Código comentado e organizado

## 🚀 Como Executar

1. Execute `terraform init`
2. Execute `terraform plan`
3. Execute `terraform apply`
4. Verifique a estrutura criada

## 💡 Dicas

- Use `random_password` para gerar secrets seguros
- Use `time_static` para timestamps consistentes
- Organize arquivos em pastas por ambiente
- Use `for_each` ao invés de `count` para flexibilidade

## 🎓 O Que Você Aprendeu

Com este projeto, você praticou:
- ✅ Uso avançado de `for_each`
- ✅ Trabalho com múltiplos providers
- ✅ Geração de valores aleatórios
- ✅ Organização de recursos por ambiente
- ✅ Templates dinâmicos complexos

---

**Parabéns por completar o Módulo 3!** 🎉

Você está pronto para o Módulo 4: Variables, Outputs e Locals!


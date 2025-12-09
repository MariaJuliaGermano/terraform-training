# Mini-Projeto: Simulador de Infraestrutura com Gerenciamento de State

## 🎯 Objetivo do Projeto

Criar um projeto Terraform que simula uma infraestrutura complexa com múltiplos recursos e dependências, permitindo praticar todos os comandos de gerenciamento de state aprendidos no módulo.

## 📚 Conceitos Aplicados

- Ciclo completo: init → plan → apply
- Gerenciamento de state
- Comandos de state (list, show, mv, rm)
- Refatoração sem recriar recursos
- Trabalho com dependências complexas

## 🏗️ O Que Será Criado

O projeto simula uma "infraestrutura" com:
1. **Camada de Configuração**: Arquivos de configuração base
2. **Camada de Aplicação**: Arquivos de aplicação que dependem da configuração
3. **Camada de Dados**: Arquivos de dados que dependem da aplicação
4. **Camada de Documentação**: Arquivos de documentação consolidados

## 📝 Especificações

### Estrutura da Infraestrutura

```
infraestrutura/
├── config/
│   ├── base.txt
│   └── ambiente.txt
├── app/
│   ├── app1.txt
│   └── app2.txt
├── data/
│   └── dados.txt
└── docs/
    └── README.md
```

### Requisitos

1. Criar múltiplos recursos com dependências
2. Praticar todos os comandos de state
3. Refatorar código usando `state mv`
4. Gerenciar state de forma segura
5. Documentar o processo

## 🚀 Passo a Passo

### Fase 1: Criar Infraestrutura Inicial

1. Execute `terraform init`
2. Execute `terraform plan` e analise
3. Execute `terraform apply`
4. Use `terraform state list` para ver todos os recursos
5. Use `terraform state show` para inspecionar cada recurso

### Fase 2: Refatoração

1. Renomeie alguns resources no código
2. Use `terraform state mv` para mover no state
3. Verifique com `terraform plan` que não há mudanças

### Fase 3: Gerenciamento

1. Use `terraform state rm` para remover um recurso do state
2. Verifique que o arquivo ainda existe no sistema
3. Use `terraform show` para ver o state atual

## ✅ Checklist de Implementação

- [ ] Estrutura de recursos criada
- [ ] Dependências entre recursos configuradas
- [ ] `terraform init` executado
- [ ] `terraform plan` analisado
- [ ] `terraform apply` criou todos os recursos
- [ ] `terraform state list` mostra todos os recursos
- [ ] `terraform state show` usado para inspecionar
- [ ] Refatoração com `state mv` praticada
- [ ] `state rm` usado e verificado
- [ ] Documentação do processo criada

## 🎨 Melhorias Opcionais

1. Adicionar mais camadas de recursos
2. Criar outputs mostrando a estrutura
3. Adicionar variáveis para parametrizar
4. Criar script de backup do state
5. Documentar processo de recuperação

## 📊 Resultado Esperado

Após completar o projeto, você terá:
- Infraestrutura simulada com múltiplos recursos
- Experiência prática com todos os comandos de state
- Entendimento completo do ciclo de vida do Terraform
- Habilidade para gerenciar state em projetos reais

## 🚀 Como Executar

1. Navegue até o diretório do mini-projeto
2. Execute `terraform init`
3. Execute `terraform plan` para ver o que será criado
4. Execute `terraform apply` e confirme
5. Pratique todos os comandos de state
6. Experimente refatoração e gerenciamento

## 💡 Dicas

- Sempre execute `terraform plan` antes de `apply`
- Use `terraform state list` frequentemente para ver o que está gerenciado
- Faça backup do state antes de usar comandos de state
- Documente mudanças importantes no state

## 🎓 O Que Você Aprendeu

Com este projeto, você praticou:
- ✅ Ciclo completo de trabalho com Terraform
- ✅ Todos os comandos essenciais
- ✅ Gerenciamento avançado de state
- ✅ Refatoração sem recriar recursos
- ✅ Trabalho com dependências complexas
- ✅ Boas práticas de gerenciamento de state

---

**Parabéns por completar o Módulo 5!** 🎉

Você está pronto para o Módulo 6: Módulos e Boas Práticas!


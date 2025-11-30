# Ciclo 1.6: Sistema de Salvamento MVP

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** infraestrutura, fundacao, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de salvamento e carregamento de dados do jogo.
>
> **Critério de Sucesso:** Save/Load básico funciona (salvar e carregar dados simples).
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** Ciclo 1.1 (Setup Projeto) ✅

>___
</details>

---

## 🎯 MVP: Save/Load Básico Funcional

### Micro-Tarefas

- [ ] **1.6.1** Criar SaveGame class base (1h)
  - Criar `MyProject2SaveGame.h`
  - Herdar de `USaveGame`
  - Definir estrutura básica

- [ ] **1.6.2** Definir estrutura de dados a salvar (2h)
  - Definir propriedades básicas (UPROPERTY)
  - Definir dados do personagem
  - Definir dados do jogo
  - Documentar estrutura

- [ ] **1.6.3** Implementar serialização básica (1h)
  - Implementar serialização de dados
  - Verificar que dados são serializados corretamente
  - Testar serialização

- [ ] **1.6.4** Implementar SaveGameToSlot() (1h)
  - Criar função de salvar
  - Implementar salvamento em slot
  - Verificar que arquivo é criado

- [ ] **1.6.5** Implementar LoadGameFromSlot() (1h)
  - Criar função de carregar
  - Implementar carregamento de slot
  - Verificar que dados são carregados

- [ ] **1.6.6** Testar save/load básico (2h)
  - Testar salvar dados simples
  - Testar carregar dados salvos
  - Verificar integridade dos dados
  - Testar múltiplos saves

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de save/load base funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Save System](02-TDD/01-arquitetura/sistemas) - Sistema técnico de salvamento
- [TDD: SaveGame](02-TDD/02-api/components) - Classe SaveGame base
- [GDD: Save/Load](01-GDD/02-mecanicas/save-load) - Sistema de salvamento (se aplicável)

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] SaveGame class criada
- [ ] Estrutura de dados definida
- [ ] Serialização funciona
- [ ] SaveGameToSlot() funciona
- [ ] LoadGameFromSlot() funciona
- [ ] Testes de save/load passam

**Validação:** Deve ser possível salvar dados simples e carregá-los corretamente, mantendo integridade dos dados.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Salvar posição do personagem
- **Expansão 2:** Salvar inventário completo
- **Expansão 3:** Salvar progresso de quests
- **Expansão 4:** Sistema de múltiplos slots de save

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 1.7:** Sistema de Input MVP
- **Ciclo 1.8:** Câmera Top-Down MVP

---

**Última atualização:** 2024-12-27


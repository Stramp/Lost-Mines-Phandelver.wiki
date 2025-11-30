# Ciclo 5.6: Data Table de Loot Tables MVP

**Fase:** 2 - Meio  
**Categoria:** 5. Data Tables Completas (Expansão)  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** data-tables, expansao, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar Data Table completa de loot tables da campanha.
>
> **Critério de Sucesso:** Loot tables preenchidas com probabilidades e itens corretos.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 1.4 (Data Tables Base MVP) ✅
> - Ciclo 2.6 (Data Table de Itens Básicos) ✅

>___
</details>

---

## 🎯 MVP: Data Table de Loot Tables Completa

### Micro-Tarefas

- [ ] **5.6.1** Criar LootTableDataTable.h (estrutura) (2h)
  - Criar estrutura FTableRowBase
  - Definir campos (Probabilities, Rarities, ItemLists, etc.)
  - Verificar estrutura

- [ ] **5.6.2** Definir campos (Probabilities, Rarities, ItemLists, etc.) (1h)
  - Definir todos os campos necessários
  - Configurar UPROPERTY
  - Verificar campos

- [ ] **5.6.3** Criar Data Table asset (1h)
  - Criar asset no editor
  - Configurar estrutura
  - Verificar asset

- [ ] **5.6.4** Preencher loot tables da campanha (3h)
  - Preencher loot tables por área
  - Preencher loot tables por inimigo
  - Verificar dados

- [ ] **5.6.5** Validar dados (1h)
  - Testar validação
  - Corrigir erros
  - Verificar integridade

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (se aplicável)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Documentação Relacionada](02-TDD/...) - Descrição
- [GDD: Documentação Relacionada](01-GDD/...) - Descrição (se aplicável)

**Ação:** Atualizar documentos acima ao completar este ciclo.
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] LootTableDataTable.h criado
- [ ] Campos definidos
- [ ] Data Table asset criado
- [ ] Loot tables preenchidas
- [ ] Dados validados

**Validação:** Data Table deve conter loot tables com probabilidades e itens corretos.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 5.7:** Validação Completa MVP
- **Ciclo 13.1:** Sistema de Loot Tables Completo (Fase 2)

---

**Última atualização:** 2024-12-27


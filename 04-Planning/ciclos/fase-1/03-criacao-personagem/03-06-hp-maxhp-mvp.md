# Ciclo 3.6: HP/MaxHP MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ✅ Completo  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** Sys: Character, P0: Critical

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo de HP/MaxHP seguindo TDD.
>
> **Critério de Sucesso:** HP calcula corretamente por classe e nível (D&D 5e).
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 8h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 2.2 (Data Table de Classes) ✅
> - Ciclo 3.3 (Ability Modifiers MVP) ✅

>___
</details>

---

## 🎯 MVP: HP/MaxHP Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [x] **3.6.1** Escrever testes de HP/MaxHP (Red) (2h)
  - Criado `HPTests.cpp` em `Source/MyProject2/Tests/Task_3.6_HPMaxHPMVP/`
  - 7 testes para `CalculateHPGainForLevel` (nível 1, 2+, diferentes HitDie, CON modifiers)
  - 8 testes para `CalculateMaxHP` (single class, multiclass, error cases)
  - Testes usam dados reais da `ClassDataTable`

### Fase 2: Green (Implementação Mínima)

- [x] **3.6.2** Implementar cálculo de HP (Green) (2h)
  - Implementado `CalculationHelpers::CalculateHPGainForLevel()`
  - Implementado `CalculationHelpers::CalculateMaxHP()`
  - Todos os testes passando

### Fase 3: Refactor (Melhorar com Segurança)

- [x] **3.6.3** Refatorar com testes garantindo (2h)
  - Implementação usa dados da `ClassDataTable` (data-driven)
  - Busca por `ClassID` (não `Name`) para consistência
  - Função `FindClassIDByName` criada para conversão Name → ID
  - Testes garantem comportamento correto

### Fase 4: Expansão (Diferentes Classes e Níveis)

- [x] **3.6.4** Testar com diferentes classes e níveis (2h)
  - Testes cobrem Fighter, Wizard, multiclass
  - Testes cobrem níveis 1-5
  - Validação completa implementada

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [x] Código implementado e testado
- [x] Testes passando (Red → Green → Refactor)
- [x] Documentação GDD/TDD atualizada (se aplicável)
- [x] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Cálculo de HP](02-TDD/04-regras-dnd/personagem/hp-calculation) - Regras de cálculo de HP
- [API: CalculationHelpers](calculation-helpers) - Funções de cálculo

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Testes de HP/MaxHP escritos (Red)
- [x] Cálculo de HP implementado (Green)
- [x] Função refatorada (Refactor)
- [x] Diferentes classes e níveis testados
- [x] Documentação atualizada (Definition of Done)

**Validação:** 
- HP nível 1 deve ser HitDie + CON modifier
- HP níveis 2+ deve ser (HitDie/2 + 1) + CON modifier
- Todas as classes devem calcular corretamente

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para Tough feat (+2 HP por nível)
- **Expansão 2:** Suporte para Hill Dwarf (+1 HP por nível)
- **Expansão 3:** Cálculo de HP máximo com múltiplas fontes

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.7:** UI de Seleção de Raça MVP
- **Ciclo 4.3:** Sistema de Combate Básico MVP

---

**Última atualização:** 2024-12-27


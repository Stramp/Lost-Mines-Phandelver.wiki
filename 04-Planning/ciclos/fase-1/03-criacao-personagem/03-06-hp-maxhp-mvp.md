# Ciclo 3.6: HP/MaxHP MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** criacao-personagem, personagem, prioridade-alta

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

- [ ] **3.6.1** Escrever testes de HP/MaxHP (Red) (2h)
  - Criar CalculationHelpersTests.cpp
  - Escrever teste para HP nível 1 (HitDie + CON modifier)
  - Escrever teste para HP nível 2+ (HitDie/2 + 1 + CON modifier)
  - Escrever teste para diferentes classes
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [ ] **3.6.2** Implementar cálculo de HP (Green) (2h)
  - Criar CalculationHelpers::CalculateHP()
  - Implementar HP nível 1
  - Implementar HP níveis 2+
  - Fazer testes passarem

### Fase 3: Refactor (Melhorar com Segurança)

- [ ] **3.6.3** Refatorar com testes garantindo (2h)
  - Melhorar implementação
  - Carregar HitDie da Data Table
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Diferentes Classes e Níveis)

- [ ] **3.6.4** Testar com diferentes classes e níveis (2h)
  - Testar todas as classes
  - Testar níveis 1-5
  - Validar implementação

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (Red → Green → Refactor)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Cálculo de HP](02-TDD/04-regras-dnd/personagem/hp-calculation) - Regras de cálculo de HP
- [API: CalculationHelpers](02-TDD/02-api/utils/calculation-helpers) - Funções de cálculo

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Testes de HP/MaxHP escritos (Red)
- [ ] Cálculo de HP implementado (Green)
- [ ] Função refatorada (Refactor)
- [ ] Diferentes classes e níveis testados
- [ ] Documentação atualizada (Definition of Done)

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


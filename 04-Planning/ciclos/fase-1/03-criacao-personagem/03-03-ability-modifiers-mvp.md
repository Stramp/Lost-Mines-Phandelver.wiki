# Ciclo 3.3: Ability Modifiers MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ✅ Concluído  
**Prioridade:** 🔴 Crítica

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo de Ability Modifiers seguindo TDD.
>
> **Critério de Sucesso:** Ability Modifiers calculam corretamente para scores 1-30.
>
> **Tempo Estimado:** 4-6 horas (soma das micro-tarefas: 4h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** Ciclo 1.1 (Setup Projeto) ✅

>___
</details>

---

## 🎯 MVP: Ability Modifiers Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [x] **3.3.1** Escrever testes de Ability Modifiers (Red) (1h) ✅
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Criar CalculationHelpersTests.cpp
  - Escrever teste para score 10 (modificador 0)
  - Escrever teste para score 15 (modificador +2)
  - Escrever teste para score 8 (modificador -1)
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [x] **3.3.2** Implementar CalculationHelpers::CalculateAbilityModifier (Green) (1h) ✅
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Criar CalculationHelpers.h/cpp
  - Implementar função mínima
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [x] **3.3.3** Refatorar com testes garantindo (1h) ✅
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Melhorar implementação
  - Implementar fórmula D&D 5e: (Score - 10) / 2
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Edge Cases)

- [x] **3.3.4** Testar edge cases (1-30) (1h) ✅
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Escrever testes para scores extremos
  - Testar scores 1-30
  - Verificar que todos passam
  - Validar implementação

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Testes de Ability Modifiers escritos (Red)
- [x] CalculateAbilityModifier implementado (Green)
- [x] Função refatorada (Refactor)
- [x] Edge cases testados

**Validação:** 
- Score 10 deve retornar modificador 0
- Score 15 deve retornar modificador +2
- Score 8 deve retornar modificador -1
- Todos os scores 1-30 devem calcular corretamente

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para modificadores temporários (ex: Bless spell)
- **Expansão 2:** Suporte para modificadores de equipamentos
- **Expansão 3:** Cálculo de modificadores com múltiplas fontes

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.4:** Proficiency Bonus MVP (TDD) ✅
- **Ciclo 3.5:** AC Base MVP (TDD)

---

**Última atualização:** 2024-12-27


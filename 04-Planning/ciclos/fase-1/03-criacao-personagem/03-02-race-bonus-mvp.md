# Ciclo 3.2: Race Bonus MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de Race Bonus seguindo TDD.
>
> **Critério de Sucesso:** Race Bonus aplica bônus raciais corretamente para todas as raças.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 2.1 (Data Table de Raças) ✅
> - Ciclo 3.1 (Point Buy MVP)

>___
</details>

---

## 🎯 MVP: Race Bonus Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [ ] **3.2.1** Escrever testes de Race Bonus (Red) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Criar RaceBonusMotorTests.cpp
  - Escrever teste para aplicar bônus de Human (+1 em todas)
  - Escrever teste para aplicar bônus de Elf (+2 DEX, +1 INT)
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [ ] **3.2.2** Implementar RaceBonusMotor mínimo (Green) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Criar RaceBonusMotor.h/cpp
  - Implementar ApplyRaceBonuses() mínimo
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [ ] **3.2.3** Refatorar com testes garantindo (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Melhorar implementação
  - Carregar dados da Data Table
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Todas as Raças)

- [ ] **3.2.4** Testar todas as raças (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** criacao-personagem, personagem, prioridade-alta
  - Escrever testes para todas as raças
  - Verificar que todas passam
  - Corrigir problemas encontrados
  - Validar implementação

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Testes de Race Bonus escritos (Red)
- [ ] RaceBonusMotor mínimo implementado (Green)
- [ ] RaceBonusMotor refatorado (Refactor)
- [ ] Todas as raças testadas

**Validação:** 
- Human deve aplicar +1 em todas as abilities
- Elf deve aplicar +2 DEX e +1 INT
- Todas as raças devem aplicar bônus corretos

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para Variant Human (feat no nível 1)
- **Expansão 2:** Suporte para sub-raças (ex: High Elf, Wood Elf)
- **Expansão 3:** Validação de bônus raciais customizados

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.3:** Ability Modifiers MVP (TDD) ✅
- **Ciclo 3.7:** UI de Seleção de Raça MVP

---

**Última atualização:** 2024-12-27


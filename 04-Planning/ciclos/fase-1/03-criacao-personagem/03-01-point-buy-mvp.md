# Ciclo 3.1: Point Buy MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** 🔄 Em Progresso  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** criacao-personagem, personagem, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de Point Buy D&D 5e seguindo TDD (Test-Driven Development).
>
> **Critério de Sucesso:** Point Buy calcula custos corretamente e valida alocação de 27 pontos.
>
> **Tempo Estimado:** 8-12 horas (soma das micro-tarefas: 10h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 1.1 (Setup Projeto) ✅
> - Ciclo 2.1 (Data Table de Raças) ✅

>___
</details>

---

## 🎯 MVP: Point Buy Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [x] **3.1.1** Escrever testes de Point Buy (Red) (2h) ✅
  - Criar `PointBuyMotorTests.cpp`
  - Escrever teste para CalculatePointBuyCost(15) = 9
  - Escrever teste para validação de 27 pontos
  - Verificar que testes falham (função não existe)

### Fase 2: Green (Implementação Mínima)

- [x] **3.1.2** Implementar PointBuyMotor mínimo (Green) (2h) ✅
  - Criar `PointBuyMotor.h/cpp`
  - Implementar CalculatePointBuyCost() mínimo
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [ ] **3.1.3** Refatorar PointBuyMotor (Refactor) (2h)
  - Melhorar implementação
  - Adicionar tabela completa de custos D&D 5e
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Validação)

- [ ] **3.1.4** Escrever testes de validação (27 pontos) (1h)
  - Escrever teste para validação de total
  - Escrever teste para alocação válida
  - Escrever teste para alocação inválida
  - Verificar que testes falham

- [ ] **3.1.5** Implementar validação (1h)
  - Implementar ValidateAllocation()
  - Fazer testes passarem
  - Verificar validação

### Fase 5: Expansão (Tabela Completa)

- [ ] **3.1.6** Escrever testes de custos por score (1h)
  - Escrever testes para todos os scores (8-15)
  - Verificar que testes falham (se necessário)

- [ ] **3.1.7** Implementar tabela de custos D&D 5e (1h)
  - Implementar tabela completa
  - Verificar que todos os testes passam
  - Documentar tabela

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (Red → Green → Refactor)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Point Buy Algorithm](02-TDD/04-regras-dnd/criacao/point-buy-algorithm) - Algoritmo de Point Buy
- [TDD: API - PointBuyMotor](02-TDD/02-api/motores/point-buy-motor) - Motor de Point Buy
- [GDD: Criação de Personagem](01-GDD/02-mecanicas/sistemas-personagem) - Sistema de criação

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Testes de Point Buy escritos (Red)
- [x] PointBuyMotor mínimo implementado (Green)
- [ ] PointBuyMotor refatorado (Refactor)
- [ ] Testes de validação escritos e passando
- [ ] Validação implementada
- [ ] Tabela de custos D&D 5e completa
- [ ] Todos os testes passam
- [ ] Documentação atualizada (Definition of Done)

**Validação:** 
- CalculatePointBuyCost(15) deve retornar 9
- ValidateAllocation() deve validar corretamente alocação de 27 pontos
- Todos os scores de 8-15 devem ter custos corretos

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para Point Buy customizado (diferente de 27 pontos)
- **Expansão 2:** Validação de limites mínimos/máximos por ability
- **Expansão 3:** UI para visualização de custos em tempo real

---

## 📋 Tabela de Custos D&D 5e

| Score | Custo |
|-------|-------|
| 8     | 0     |
| 9     | 1     |
| 10    | 2     |
| 11    | 3     |
| 12    | 4     |
| 13    | 5     |
| 14    | 7     |
| 15    | 9     |

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.2:** Race Bonus MVP (TDD)
- **Ciclo 3.3:** Ability Modifiers MVP (TDD) ✅

---

**Última atualização:** 2024-12-27


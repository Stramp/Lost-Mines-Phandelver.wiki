# Ciclo 3.5: AC Base MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** criacao-personagem, personagem, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo de AC base seguindo TDD.
>
> **Critério de Sucesso:** AC calcula corretamente (10 + DEX) e com armaduras.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 8h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 3.3 (Ability Modifiers MVP) ✅
> - Ciclo 2.6 (Data Table de Itens Básicos) ✅

>___
</details>

---

## 🎯 MVP: AC Base Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [ ] **3.5.1** Escrever testes de AC base (Red) (2h)
  - Criar CalculationHelpersTests.cpp
  - Escrever teste para AC base (10 + DEX modifier)
  - Escrever teste para AC com armadura leve
  - Escrever teste para AC com escudo
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [ ] **3.5.2** Implementar cálculo de AC (Green) (2h)
  - Criar CalculationHelpers::CalculateAC()
  - Implementar AC base (10 + DEX)
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [ ] **3.5.3** Refatorar com testes garantindo (2h)
  - Melhorar implementação
  - Adicionar suporte para armaduras
  - Adicionar suporte para escudo
  - Verificar que testes ainda passam

### Fase 4: Expansão (Diferentes Armaduras)

- [ ] **3.5.4** Testar com diferentes armaduras (2h)
  - Testar armaduras leves
  - Testar armaduras médias
  - Testar armaduras pesadas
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
- [TDD: Cálculo de AC](02-TDD/04-regras-dnd/combate/ac-calculation) - Regras de cálculo de AC
- [API: CalculationHelpers](02-TDD/02-api/utils/calculation-helpers) - Funções de cálculo

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Testes de AC base escritos (Red)
- [ ] Cálculo de AC implementado (Green)
- [ ] Função refatorada (Refactor)
- [ ] Diferentes armaduras testadas
- [ ] Documentação atualizada (Definition of Done)

**Validação:** 
- AC base deve ser 10 + DEX modifier
- AC com armadura leve deve usar regras D&D 5e
- AC com escudo deve adicionar +2
- Todas as regras D&D 5e devem ser implementadas

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para armaduras mágicas
- **Expansão 2:** Suporte para escudos mágicos
- **Expansão 3:** Cálculo de AC com múltiplas fontes de bônus

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.6:** HP/MaxHP MVP (TDD)
- **Ciclo 8.2:** Sistema de Cálculo de AC Completo (Fase 2)

---

**Última atualização:** 2024-12-27


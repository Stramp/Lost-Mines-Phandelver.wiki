# Ciclo 3.3: Ability Modifiers MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ✅ Concluído  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** Sys: Character, P0: Critical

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
  - Criar CalculationHelpersTests.cpp
  - Escrever teste para score 10 (modificador 0)
  - Escrever teste para score 15 (modificador +2)
  - Escrever teste para score 8 (modificador -1)
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [x] **3.3.2** Implementar CalculationHelpers::CalculateAbilityModifier (Green) (1h) ✅
  - Criar CalculationHelpers.h/cpp
  - Implementar função mínima
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [x] **3.3.3** Refatorar com testes garantindo (1h) ✅
  - Melhorar implementação
  - Implementar fórmula D&D 5e: (Score - 10) / 2
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Edge Cases)

- [x] **3.3.4** Testar edge cases (1-30) (1h) ✅
  - Escrever testes para scores extremos
  - Testar scores 1-30
  - Verificar que todos passam
  - Validar implementação

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [x] Código implementado e testado
- [x] Testes passando (Red → Green → Refactor)
- [x] Documentação GDD/TDD atualizada (se aplicável)
- [x] CHANGELOG.md atualizado (se mudança significativa)

## 🧪 Testes Automatizados

**Localização:** `Source/MyProject2/Tests/Task_3.3_AbilityModifiersMVP/AbilityModifiersTests.cpp`

**Cobertura:** 10 testes, 100% passando

**O que os testes garantem:**
- ✅ Cálculo correto de Ability Modifiers seguindo fórmula D&D 5e: `floor((Score - 10) / 2)`
- ✅ Valores corretos para scores 1, 8, 10, 11, 12, 13, 14, 15, 20, 30
- ✅ Suporte para modificadores negativos (scores < 10)
- ✅ Suporte para modificadores positivos (scores > 10)
- ✅ Modificador zero para score 10 (base)

**Como funcionam:**
- Testes seguem TDD (valores esperados hardcoded, sem lógica interna)
- Testes chamam função real `CalculationHelpers::CalculateAbilityModifier`
- Valores esperados são fixos e conhecidos (ex: score 15 → modifier +2)
- Testes são independentes e rápidos (< 1 segundo cada)

**Como executar:**
- **PowerShell:** `.\scripts\tests\run_tests_with_categories.ps1` → Selecionar "Issue-3.3"
- **Unreal Editor:** Window → Developer Tools → Automation → MyProject2.AbilityModifiers → Run Tests

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Ability Modifiers](02-TDD/04-regras-dnd/personagem/ability-scores) - Cálculo de modificadores
- [TDD: API - CalculationHelpers](calculation-helpers) - Funções de cálculo
- [GDD: Sistemas de Personagem](sistemas-personagem) - Sistema de atributos

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Fórmula D&D 5e para Ability Modifier:**

```
FUNCTION CalculateAbilityModifier(AbilityScore: INTEGER) RETURNS INTEGER
    IF AbilityScore < 1 OR AbilityScore > 30 THEN
        RETURN 0  // Valores fora do range padrão
    END IF
    
    // Fórmula D&D 5e: (Score - 10) / 2, arredondado para baixo
    Modifier = (AbilityScore - 10) / 2
    
    RETURN Modifier
END FUNCTION
```

**Exemplos:**
- Score 10 → Modifier = (10 - 10) / 2 = 0
- Score 15 → Modifier = (15 - 10) / 2 = 2
- Score 8 → Modifier = (8 - 10) / 2 = -1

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
- **Ciclo 3.5:** AC Base MVP (TDD) ✅
- **Ciclo 3.6:** HP/MaxHP MVP (TDD) ✅
- **Ciclo 3.7:** UI de Seleção de Raça MVP

---

**Última atualização:** 2025-01-25


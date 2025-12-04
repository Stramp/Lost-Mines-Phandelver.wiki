# Ciclo 3.4: Proficiency Bonus MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ✅ Concluído  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** Sys: Character, P0: Critical

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo de Proficiency Bonus seguindo TDD.
>
> **Critério de Sucesso:** Proficiency Bonus calcula corretamente por nível (D&D 5e).
>
> **Tempo Estimado:** 4-6 horas (soma das micro-tarefas: 4h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** Ciclo 1.1 (Setup Projeto) ✅

>___
</details>

---

## 🎯 MVP: Proficiency Bonus Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [x] **3.4.1** Escrever testes de Proficiency Bonus (Red) (1h) ✅
  - Criar CalculationHelpersTests.cpp
  - Escrever teste para nível 1 (bônus +2)
  - Escrever teste para nível 5 (bônus +3)
  - Escrever teste para nível 9 (bônus +4)
  - Verificar que testes falham

### Fase 2: Green (Implementação Mínima)

- [x] **3.4.2** Implementar CalculationHelpers::CalculateProficiencyBonus (Green) (1h) ✅
  - Implementar função mínima
  - Fazer testes passarem
  - Verificar que testes passam

### Fase 3: Refactor (Melhorar com Segurança)

- [x] **3.4.3** Refatorar com testes garantindo (1h) ✅
  - Melhorar implementação
  - Implementar fórmula D&D 5e: 2 + ((Level - 1) / 4)
  - Verificar que testes ainda passam
  - Otimizar código

### Fase 4: Expansão (Progressão)

- [x] **3.4.4** Testar progressão por nível (1h) ✅
  - Escrever testes para níveis 1-20
  - Verificar progressão correta
  - Validar implementação

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [x] Código implementado e testado
- [x] Testes passando (Red → Green → Refactor)
- [x] Documentação GDD/TDD atualizada (se aplicável)
- [x] CHANGELOG.md atualizado (se mudança significativa)

## 🧪 Testes Automatizados

**Localização:** `Source/MyProject2/Tests/Task_3.4_ProficiencyBonusMVP/ProficiencyBonusTests.cpp`

**Cobertura:** 10 testes, 100% passando

**O que os testes garantem:**
- ✅ Cálculo correto de Proficiency Bonus seguindo fórmula D&D 5e: `2 + floor((Level - 1) / 4)`
- ✅ Valores corretos para níveis 1, 4, 5, 8, 9, 12, 13, 16, 17, 20
- ✅ Progressão correta por faixas de nível (1-4: +2, 5-8: +3, 9-12: +4, 13-16: +5, 17-20: +6)
- ✅ Validação de níveis fora do range (retorna 0)

**Como funcionam:**
- Testes seguem TDD (valores esperados hardcoded, sem lógica interna)
- Testes chamam função real `CalculationHelpers::CalculateProficiencyBonus`
- Valores esperados são fixos e conhecidos (ex: nível 5 → bônus +3)
- Testes são independentes e rápidos (< 1 segundo cada)

**Como executar:**
- **PowerShell:** `.\scripts\tests\run_tests_with_categories.ps1` → Selecionar "Issue-3.4"
- **Unreal Editor:** Window → Developer Tools → Automation → MyProject2.ProficiencyBonus → Run Tests

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Proficiency Bonus](02-TDD/04-regras-dnd/personagem/proficiency) - Cálculo de bônus de proficiência
- [TDD: API - CalculationHelpers](calculation-helpers) - Funções de cálculo
- [GDD: Sistemas de Personagem](sistemas-personagem) - Sistema de progressão

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Fórmula D&D 5e para Proficiency Bonus:**

```
FUNCTION CalculateProficiencyBonus(CharacterLevel: INTEGER) RETURNS INTEGER
    IF CharacterLevel < 1 OR CharacterLevel > 20 THEN
        RETURN 0  // Níveis fora do range padrão
    END IF
    
    // Fórmula D&D 5e: +2 a cada 4 níveis (arredondado para cima)
    // Nível 1-4: +2, 5-8: +3, 9-12: +4, 13-16: +5, 17-20: +6
    Bonus = 2 + ((CharacterLevel - 1) / 4)
    
    RETURN Bonus
END FUNCTION
```

**Tabela de Referência D&D 5e:**

| Nível | Bônus | Nível | Bônus |
|-------|-------|-------|-------|
| 1-4   | +2    | 13-16 | +5    |
| 5-8   | +3    | 17-20 | +6    |
| 9-12  | +4    |       |       |

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Testes de Proficiency Bonus escritos (Red)
- [x] CalculateProficiencyBonus implementado (Green)
- [x] Função refatorada (Refactor)
- [x] Progressão por nível testada

**Validação:** 
- Nível 1 deve retornar bônus +2
- Nível 5 deve retornar bônus +3
- Nível 9 deve retornar bônus +4
- Progressão deve seguir tabela D&D 5e

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para multiclassing (proficiência baseada em nível total)
- **Expansão 2:** Suporte para bônus de proficiência customizados
- **Expansão 3:** Cálculo de proficiência com múltiplas fontes

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.5:** AC Base MVP (TDD) ✅
- **Ciclo 3.6:** HP/MaxHP MVP (TDD) ✅
- **Ciclo 3.7:** UI de Seleção de Raça MVP

---

**Última atualização:** 2025-01-25


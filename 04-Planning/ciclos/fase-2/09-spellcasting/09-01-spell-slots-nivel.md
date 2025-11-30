# Ciclo 9.1: Sistema de Spell Slots por Nível MVP

**Fase:** 2 - Meio  
**Categoria:** 9. Sistema de Spellcasting Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** spellcasting, magias, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de spell slots por nível D&D 5e por classe.
>
> **Critério de Sucesso:** Sistema gerencia spell slots corretamente por nível de classe e recupera slots.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 2.2 (Data Table de Classes) ✅
> - Ciclo 5.1 (Data Table de Magias MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Spell Slots por Nível Funcional

### Micro-Tarefas

- [ ] **9.1.1** Implementar tabela D&D 5e por classe (2h)
  - Criar tabela de spell slots por classe e nível
  - Implementar níveis 1-5
  - Verificar tabela

- [ ] **9.1.2** Implementar spell slots por nível de classe (2h)
  - Carregar spell slots da tabela
  - Aplicar por nível
  - Testar spell slots
  - Verificar spell slots

- [ ] **9.1.3** Implementar recuperação de slots (2h)
  - Implementar recuperação em Long Rest
  - Implementar recuperação especial (Warlock em Short Rest)
  - Testar recuperação
  - Verificar recuperação

- [ ] **9.1.4** Testar spell slots (1h)
  - Testar por nível
  - Testar recuperação
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de spell slots funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Spellcasting](01-GDD/02-mecanicas/spellcasting) - Sistema de magia
- [TDD: Spell Slots System](02-TDD/04-regras-dnd/spellcasting/spell-slots) - Sistema técnico de spell slots
- [TDD: Spell Slots Table](02-TDD/03-dados/data-tables/personagem/spell-slots-table) - Tabela de spell slots

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Sistema de Spell Slots:**

```
FUNCTION GetSpellSlotsForLevel(Class: ClassType, Level: INTEGER) RETURNS MAP<INTEGER, INTEGER>
    // Retorna mapa: Nível do Slot -> Quantidade de Slots
    // Exemplo: {1: 2, 2: 0} = 2 slots de nível 1, 0 slots de nível 2
    
    // Consultar tabela D&D 5e baseada na classe
    SWITCH Class
        CASE WIZARD, SORCERER:
            RETURN GetFullCasterSlots(Level)
        CASE CLERIC, DRUID:
            RETURN GetFullCasterSlots(Level)
        CASE PALADIN, RANGER:
            RETURN GetHalfCasterSlots(Level)
        CASE WARLOCK:
            RETURN GetWarlockSlots(Level)  // Warlock tem sistema diferente
        DEFAULT:
            RETURN EMPTY_MAP
    END SWITCH
END FUNCTION

FUNCTION RecoverSpellSlots(Character: Character, RestType: RestType)
    SWITCH RestType
        CASE SHORT_REST:
            // Apenas Warlock recupera slots em short rest
            IF Character.Class == WARLOCK THEN
                Character.SpellSlots = GetSpellSlotsForLevel(Character.Class, Character.Level)
            END IF
            
        CASE LONG_REST:
            // Todas as classes recuperam slots em long rest
            Character.SpellSlots = GetSpellSlotsForLevel(Character.Class, Character.Level)
    END SWITCH
END FUNCTION
```

**Tabela de Spell Slots - Full Caster (Wizard, Sorcerer, Cleric, Druid):**

| Nível | 1º | 2º | 3º | 4º | 5º | 6º | 7º | 8º | 9º |
|-------|----|----|----|----|----|----|----|----|----|
| 1     | 2  | -  | -  | -  | -  | -  | -  | -  | -  |
| 2     | 3  | -  | -  | -  | -  | -  | -  | -  | -  |
| 3     | 4  | 2  | -  | -  | -  | -  | -  | -  | -  |
| 4     | 4  | 3  | -  | -  | -  | -  | -  | -  | -  |
| 5     | 4  | 3  | 2  | -  | -  | -  | -  | -  | -  |
| ...   | ...| ...| ...| ...| ...| ...| ...| ...| ...|

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Tabela D&D 5e implementada
- [ ] Spell slots por nível funcionam
- [ ] Recuperação de slots funciona
- [ ] Testes passam

**Validação:** Sistema deve gerenciar spell slots corretamente por classe e nível, e recuperar slots adequadamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 9.2:** Sistema de Preparação de Magias MVP
- **Ciclo 9.3:** Sistema de Magias Conhecidas MVP

---

**Última atualização:** 2024-12-27


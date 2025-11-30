# Ciclo 7.1: Sistema de Level Up MVP

**Fase:** 2 - Meio  
**Categoria:** 7. Sistema de Personagem Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** personagem, sistemas, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de level up D&D 5e (níveis 1-5).
>
> **Critério de Sucesso:** Sistema detecta XP suficiente, triggera level up e aumenta HP.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 14.2 (Sistema de XP por Nível MVP)
> - Ciclo 3.6 (HP/MaxHP MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Level Up Funcional

### Micro-Tarefas

- [ ] **7.1.1** Implementar tabela XP D&D 5e (níveis 1-5) (1h)
  - Criar tabela de XP
  - Implementar níveis 1-5
  - Verificar tabela

- [ ] **7.1.2** Implementar verificação de XP (1h)
  - Verificar XP atual vs necessário
  - Detectar quando XP suficiente
  - Testar verificação
  - Verificar verificação

- [ ] **7.1.3** Implementar trigger de level up (1h)
  - Criar evento de level up
  - Notificar sistemas
  - Testar trigger
  - Verificar trigger

- [ ] **7.1.4** Implementar aumento de HP por nível (2h)
  - Calcular novo HP
  - Aplicar aumento
  - Testar aumento
  - Verificar aumento

- [ ] **7.1.5** Testar level up (1h)
  - Testar verificação de XP
  - Testar trigger
  - Testar aumento de HP
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de level up funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Progressão de Personagem](01-GDD/02-mecanicas/sistemas-personagem/progressao) - Sistema de level up
- [GDD: Economia - XP](01-GDD/05-economia/xp) - Sistema de experiência
- [TDD: Level Up System](02-TDD/04-regras-dnd/personagem/level-up) - Sistema técnico de level up
- [TDD: XP Table](02-TDD/03-dados/data-tables/personagem/xp-table) - Tabela de XP

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Sistema de Level Up:**

```
FUNCTION CheckLevelUp(Character: Character) RETURNS BOOLEAN
    CurrentLevel = Character.Level
    CurrentXP = Character.ExperiencePoints
    
    // Consultar tabela de XP D&D 5e
    RequiredXP = GetXPForLevel(CurrentLevel + 1)
    
    IF CurrentXP >= RequiredXP THEN
        // Trigger level up
        Character.Level = CurrentLevel + 1
        
        // Calcular novo HP (Hit Die + CON modifier)
        HitDie = Character.Class.HitDie
        ConstitutionMod = Character.GetAbilityModifier(CONSTITUTION)
        HPIncrease = RollDie(HitDie) + ConstitutionMod
        
        Character.MaxHP = Character.MaxHP + HPIncrease
        Character.CurrentHP = Character.CurrentHP + HPIncrease
        
        // Atualizar Proficiency Bonus
        Character.ProficiencyBonus = CalculateProficiencyBonus(Character.Level)
        
        // Notificar level up
        ShowNotification("Level Up! Você alcançou nível " + Character.Level)
        PlayEffect("LevelUp")
        
        RETURN TRUE
    END IF
    
    RETURN FALSE
END FUNCTION
```

**Tabela de XP D&D 5e (Referência):**

| Nível | XP Necessário | Nível | XP Necessário |
|-------|---------------|-------|---------------|
| 1     | 0             | 11    | 85,000         |
| 2     | 300           | 12    | 100,000        |
| 3     | 900           | 13    | 120,000        |
| 4     | 2,700         | 14    | 140,000        |
| 5     | 6,500         | 15    | 165,000        |
| 6     | 14,000        | 16    | 195,000        |
| 7     | 23,000        | 17    | 225,000        |
| 8     | 34,000        | 18    | 265,000        |
| 9     | 48,000        | 19    | 305,000        |
| 10    | 64,000        | 20    | 355,000        |

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Tabela XP implementada
- [ ] Verificação de XP funciona
- [ ] Trigger de level up funciona
- [ ] Aumento de HP funciona
- [ ] Testes passam

**Validação:** Sistema deve detectar XP suficiente, triggerar level up e aumentar HP corretamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 7.2:** Sistema de ASI MVP
- **Ciclo 7.3:** Sistema de Features de Classe MVP

---

**Última atualização:** 2024-12-27


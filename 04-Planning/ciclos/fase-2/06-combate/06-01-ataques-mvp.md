# Ciclo 6.1: Sistema de Ataques MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** combate, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema completo de ataques (melee, ranged) com cooldowns e cálculos D&D 5e.
>
> **Critério de Sucesso:** Sistema calcula to-hit e dano corretamente com cooldowns baseados em rounds.
>
> **Tempo Estimado:** 8-10 horas
>
> **Dependências:** 
> - Ciclo 4.3 (Sistema de Combate Básico MVP)
> - Ciclo 3.3 (Ability Modifiers MVP) ✅

>___
</details>

---

## 🎯 MVP: Sistema de Ataques Funcional

### Micro-Tarefas

- [ ] **6.1.1** Criar estrutura de ataques (melee, ranged) (2h)
  - Criar enum de tipos de ataque
  - Criar estrutura de dados
  - Verificar estrutura

- [ ] **6.1.2** Implementar cooldowns baseados em rounds (2h)
  - Implementar sistema de rounds
  - Implementar cooldowns por tipo de ataque
  - Testar cooldowns
  - Verificar cooldowns

- [ ] **6.1.3** Implementar cálculo de to-hit (d20 + modifiers) (2h)
  - Implementar rolagem d20
  - Adicionar modificadores (STR/DEX + proficiência)
  - Testar cálculo
  - Verificar cálculo

- [ ] **6.1.4** Implementar cálculo de dano (2h)
  - Implementar rolagem de dados de dano
  - Adicionar modificadores
  - Testar cálculo
  - Verificar cálculo

- [ ] **6.1.5** Testar ataques (1h)
  - Testar ataques melee
  - Testar ataques ranged
  - Testar cooldowns
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de ataques funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Sistema de Combate - Ataques](01-GDD/02-mecanicas/sistema-combate/ataques) - Mecânicas de ataques
- [TDD: Attack Roll Algorithm](02-TDD/04-regras-dnd/combate/attack-roll-algorithm) - Algoritmo de to-hit
- [TDD: Pseudocódigo - Combate](02-TDD/08-pseudocodigo/combate/ataques) - Lógica de ataques

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Sistema de Ataque com To-Hit:**

```
FUNCTION PerformAttack(Attacker: Character, Target: Character, AttackType: AttackType) RETURNS AttackResult
    // 1. Calcular to-hit (d20 + modifiers)
    RollResult = RollDie(20)
    StrengthMod = Attacker.GetAbilityModifier(STRENGTH)
    ProficiencyBonus = Attacker.GetProficiencyBonus()
    ToHitBonus = StrengthMod + ProficiencyBonus
    
    TotalToHit = RollResult + ToHitBonus
    
    // 2. Verificar se acertou (TotalToHit >= Target.AC)
    IF TotalToHit >= Target.AC THEN
        // 3. Calcular dano
        WeaponDamage = RollDie(Attacker.Weapon.DamageDie)
        DamageModifier = Attacker.GetAbilityModifier(STRENGTH)
        TotalDamage = WeaponDamage + DamageModifier
        
        // 4. Verificar crítico (natural 20)
        IF RollResult == 20 THEN
            TotalDamage = TotalDamage * 2  // Crítico dobra o dano
            PlayEffect("CriticalHit")
        END IF
        
        // 5. Aplicar dano
        Target.TakeDamage(TotalDamage)
        RETURN AttackResult(SUCCESS, TotalDamage)
    ELSE
        // Errou o ataque
        PlayEffect("Miss")
        RETURN AttackResult(MISS, 0)
    END IF
END FUNCTION
```

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Estrutura de ataques criada
- [ ] Cooldowns funcionam
- [ ] Cálculo de to-hit funciona
- [ ] Cálculo de dano funciona
- [ ] Testes passam

**Validação:** Sistema deve calcular to-hit e dano corretamente seguindo regras D&D 5e, com cooldowns funcionando.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.2:** Sistema de Magias MVP
- **Ciclo 6.5:** Sistema de Críticos MVP

---

**Última atualização:** 2024-12-27


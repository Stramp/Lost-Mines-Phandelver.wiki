# Ciclo 4.3: Sistema de Combate Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, combate, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de combate (ataque melee, cálculo de dano, HP).
>
> **Critério de Sucesso:** Personagem pode atacar, causar dano e inimigo perde HP.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 4.2 (Personagem Controlável MVP)
> - Ciclo 3.5 (AC Base MVP) - ou implementar HP básico primeiro
> - Ciclo 3.6 (HP/MaxHP MVP) - ou implementar HP básico primeiro

>___
</details>

---

## 🎯 MVP: Combate Básico Funcional

### Micro-Tarefas

- [ ] **4.3.1** Criar função de ataque melee (2h)
  - Criar função AttackMelee()
  - Implementar detecção de alvo
  - Implementar range de ataque
  - Verificar função

- [ ] **4.3.2** Implementar cálculo de dano básico (2h)
  - Implementar cálculo de dano (1dX + modificador)
  - Implementar rolagem de dados
  - Integrar com Ability Modifiers
  - Testar cálculo

- [ ] **4.3.3** Implementar sistema de HP (1h)
  - Adicionar HP ao Character
  - Adicionar MaxHP
  - Implementar TakeDamage()
  - Implementar verificação de morte (HP <= 0)
  - Testar HP

- [ ] **4.3.4** Adicionar feedback visual básico (HP bar) (1h)
  - Criar Widget de HP bar
  - Implementar visualização de HP
  - Atualizar HP bar quando HP muda
  - Testar HP bar

- [ ] **4.3.5** Testar combate básico (1h)
  - Testar ataque melee
  - Testar cálculo de dano
  - Testar sistema de HP
  - Testar feedback visual
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de combate funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Sistema de Combate](01-GDD/02-mecanicas/sistema-combate) - Mecânicas de combate básico
- [TDD: Combate - Attack Roll](02-TDD/04-regras-dnd/combate/attack-roll-algorithm) - Algoritmo de ataque
- [TDD: Pseudocódigo - Combate](02-TDD/08-pseudocodigo/combate/combate) - Lógica de combate

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Ataque Melee - Descrição Técnica:**

- **Objeto:** Personagem (PlayerCharacter) com arma equipada
- **Estado Inicial:** Personagem em estado Idle, arma desembainhada
- **Ação do Jogador:** Pressionar botão de ataque (ex: Botão Esquerdo do Mouse) dentro do range de ataque (1.5m)
- **Reação do Sistema:**
  1. Verificar se há alvo válido no range
  2. Executar animação de ataque
  3. Calcular dano: `Damage = RollDie(WeaponDamageDie) + StrengthModifier`
  4. Aplicar dano ao alvo: `Target.TakeDamage(Damage)`
  5. Atualizar HP bar do alvo
  6. Verificar se alvo morreu: `IF Target.HP <= 0 THEN Target.Die()`

---

## 📊 Fluxograma do Core Loop de Combate (Alinhado com Compêndio)

```mermaid
graph TD
    A[Jogador Pressiona Botão de Ataque] --> B{Alvo no Range?}
    B -->|Não| C[Mostrar Feedback: 'Muito Longe']
    B -->|Sim| D[Executar Animação de Ataque]
    D --> E[Calcular Dano: RollDie + Modifier]
    E --> F[Aplicar Dano ao Alvo]
    F --> G[Atualizar HP Bar]
    G --> H{HP <= 0?}
    H -->|Sim| I[Alvo Morre]
    H -->|Não| J[Continuar Combate]
    I --> K[Fim do Combate]
    J --> A
```

---

## 📝 Pseudocódigo (Alinhado com Compêndio)

**Sistema de Ataque Melee:**

```
FUNCTION AttackMelee(Attacker: Character, Target: Character) RETURNS BOOLEAN
    // Verificar range
    Distance = CalculateDistance(Attacker.Position, Target.Position)
    IF Distance > MELEE_RANGE THEN
        ShowFeedback("Target too far")
        RETURN FALSE
    END IF
    
    // Executar animação
    Attacker.PlayAnimation("MeleeAttack")
    
    // Calcular dano
    WeaponDamage = RollDie(Attacker.Weapon.DamageDie)
    StrengthMod = Attacker.GetAbilityModifier(STRENGTH)
    TotalDamage = WeaponDamage + StrengthMod
    
    // Aplicar dano
    Target.TakeDamage(TotalDamage)
    
    // Atualizar UI
    UpdateHPBar(Target)
    
    // Verificar morte
    IF Target.HP <= 0 THEN
        Target.Die()
        RETURN TRUE  // Alvo morto
    END IF
    
    RETURN TRUE  // Ataque bem-sucedido
END FUNCTION
```

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Função de ataque melee funciona
- [ ] Cálculo de dano funciona corretamente
- [ ] Sistema de HP funciona
- [ ] HP bar funciona
- [ ] Testes passam

**Validação:** 
- Personagem deve conseguir atacar alvo próximo
- Dano deve ser calculado corretamente
- HP deve diminuir quando recebe dano
- HP bar deve atualizar visualmente
- Personagem deve morrer quando HP <= 0

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar cálculo de to-hit (d20 + modifiers)
- **Expansão 2:** Adicionar AC e cálculo de acerto
- **Expansão 3:** Adicionar críticos (natural 20)
- **Expansão 4:** Adicionar tipos de dano
- **Expansão 5:** Adicionar animações de ataque

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.4:** Inimigo Goblin MVP
- **Ciclo 6.1:** Sistema de Ataques MVP (Fase 2)

---

**Última atualização:** 2024-12-27


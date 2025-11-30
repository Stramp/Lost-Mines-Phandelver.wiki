# Ciclo 4.4: Inimigo Goblin MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, combate, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar inimigo Goblin com stats D&D e IA básica FSM.
>
> **Critério de Sucesso:** Goblin tem stats corretos, IA básica funciona e pathfinding básico.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 4.2 (Personagem Controlável MVP)
> - Ciclo 4.3 (Sistema de Combate Básico MVP)
> - Ciclo 5.2 (Data Table de Inimigos/Bestiário MVP) - ou criar stats básicos primeiro

>___
</details>

---

## 🎯 MVP: Inimigo Goblin Funcional

### Micro-Tarefas

- [ ] **4.4.1** Criar Goblin Blueprint (1h)
  - Criar Character Blueprint para Goblin
  - Configurar mesh básico
  - Adicionar componentes
  - Verificar Blueprint

- [ ] **4.4.2** Configurar stats D&D (HP, AC, Attack) (2h)
  - Configurar HP (7)
  - Configurar AC (15)
  - Configurar Attack (+4 to hit, 1d6+2 dano)
  - Verificar stats

- [ ] **4.4.3** Implementar IA básica FSM (Ocioso → Alerta → Combate) (2h)
  - Criar FSM básica
  - Implementar estado Ocioso
  - Implementar estado Alerta
  - Implementar estado Combate
  - Implementar transições
  - Testar FSM

- [ ] **4.4.4** Implementar pathfinding básico (1h)
  - Configurar NavMesh
  - Implementar movimento para alvo
  - Testar pathfinding
  - Verificar pathfinding

- [ ] **4.4.5** Testar comportamento (1h)
  - Testar estados da FSM
  - Testar pathfinding
  - Testar combate
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Inimigo Goblin funcional com FSM
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Bestiário - Goblin](01-GDD/03-ia-comportamento/bestiario/humanoides/goblin) - Design do Goblin
- [GDD: FSM](01-GDD/03-ia-comportamento/fsm) - Máquinas de Estado Finitas
- [TDD: FSM Implementation](02-TDD/08-pseudocodigo/ia/fsm-implementation) - Implementação de FSM
- [TDD: IA - Comportamento](02-TDD/01-arquitetura/sistemas) - Sistema de IA

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📊 Fluxograma FSM do Goblin (Alinhado com Compêndio)

```mermaid
stateDiagram-v2
    [*] --> Ocioso: Spawn
    Ocioso --> Alerta: Jogador detectado (raio 10m)
    Alerta --> Investigacao: Jogador saiu do raio
    Alerta --> Combate: Jogador no raio de ataque (1.5m)
    Investigacao --> Ocioso: Tempo limite (5s)
    Investigacao --> Combate: Jogador encontrado
    Combate --> Fuga: HP < 30%
    Combate --> [*]: HP <= 0 (Morte)
    Fuga --> Ocioso: Distância segura (20m)
    Fuga --> Combate: Jogador persegue (raio 5m)
```

**Gatilhos (Triggers):**
- **Ocioso → Alerta:** `IF DistanceToPlayer < 10m THEN State = ALERT`
- **Alerta → Combate:** `IF DistanceToPlayer < 1.5m THEN State = COMBAT`
- **Combate → Fuga:** `IF HP < 30% THEN State = FLEE`

---

## 📝 Pseudocódigo FSM (Alinhado com Compêndio)

```
CLASS GoblinAI
    State CurrentState = IDLE
    
    FUNCTION Update()
        SWITCH CurrentState
            CASE IDLE:
                IF DetectPlayer(10.0) THEN
                    CurrentState = ALERT
                    PlaySound("Alert")
                END IF
                
            CASE ALERT:
                IF DistanceToPlayer < 1.5 THEN
                    CurrentState = COMBAT
                    StartCombat()
                ELSE IF DistanceToPlayer > 10.0 THEN
                    CurrentState = INVESTIGATE
                    StartInvestigation()
                END IF
                
            CASE COMBAT:
                AttackPlayer()
                IF HP < (MaxHP * 0.3) THEN
                    CurrentState = FLEE
                    StartFleeing()
                ELSE IF HP <= 0 THEN
                    Die()
                END IF
                
            CASE FLEE:
                MoveAwayFromPlayer()
                IF DistanceToPlayer > 20.0 THEN
                    CurrentState = IDLE
                END IF
        END SWITCH
    END FUNCTION
END CLASS
```

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Goblin Blueprint criado
- [ ] Stats D&D configurados
- [ ] IA básica FSM funciona
- [ ] Pathfinding básico funciona
- [ ] Testes passam

**Validação:** 
- Goblin deve ter stats corretos (HP 7, AC 15)
- FSM deve funcionar (Ocioso → Alerta → Combate)
- Pathfinding deve funcionar para perseguir alvo

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar mais estados (Fuga, Investigação)
- **Expansão 2:** Adicionar comportamentos específicos (emboscada, fuga quando HP baixo)
- **Expansão 3:** Adicionar diferentes tipos de Goblins (archer, shaman)

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.5:** Sistema de Interação Básico MVP
- **Ciclo 12.1:** FSM Completa para Inimigos (Fase 2)

---

**Última atualização:** 2024-12-27


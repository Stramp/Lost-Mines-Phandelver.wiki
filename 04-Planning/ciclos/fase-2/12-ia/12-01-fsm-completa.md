# Ciclo 12.1: FSM Completa para Inimigos

**Fase:** 2 - Meio  
**Categoria:** 12. Sistema de IA e Comportamento  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** ia, comportamento, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar FSM completa para inimigos com todos os estados (Ocioso, Alerta, Investigação, Combate, Fuga).
>
> **Critério de Sucesso:** FSM funciona com todos os estados e transições corretas.
>
> **Tempo Estimado:** 10-14 horas
>
> **Dependências:** 
> - Ciclo 4.4 (Inimigo Goblin MVP)
> - Ciclo 4.3 (Sistema de Combate Básico MVP)

>___
</details>

---

## 🎯 MVP: FSM Completa Funcional

### Micro-Tarefas

- [ ] **12.1.1** Implementar estado Ocioso (2h)
  - Criar estado Ocioso
  - Implementar comportamento básico
  - Testar estado
  - Verificar estado

- [ ] **12.1.2** Implementar estado Alerta (2h)
  - Criar estado Alerta
  - Implementar comportamento de alerta
  - Testar estado
  - Verificar estado

- [ ] **12.1.3** Implementar estado Investigação (2h)
  - Criar estado Investigação
  - Implementar comportamento de investigação
  - Testar estado
  - Verificar estado

- [ ] **12.1.4** Implementar estado Combate (2h)
  - Criar estado Combate
  - Implementar comportamento de combate
  - Testar estado
  - Verificar estado

- [ ] **12.1.5** Implementar estado Fuga (2h)
  - Criar estado Fuga
  - Implementar comportamento de fuga
  - Testar estado
  - Verificar estado

- [ ] **12.1.6** Implementar transições entre estados (2h)
  - Implementar todas as transições
  - Validar transições
  - Testar transições
  - Verificar transições

- [ ] **12.1.7** Testar FSM (1h)
  - Testar todos os estados
  - Testar todas as transições
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] FSM completa funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: FSM - Máquinas de Estado](01-GDD/03-ia-comportamento/fsm) - Design de FSM
- [GDD: Bestiário](01-GDD/03-ia-comportamento/bestiario) - Comportamento de inimigos
- [TDD: FSM Implementation](02-TDD/08-pseudocodigo/ia/fsm-implementation) - Implementação técnica
- [TDD: IA System](02-TDD/01-arquitetura/sistemas/ia) - Sistema de IA

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📊 Fluxograma FSM Completa (Alinhado com Compêndio)

```mermaid
stateDiagram-v2
    [*] --> Ocioso: Spawn
    Ocioso --> Alerta: Jogador detectado (raio de detecção)
    Alerta --> Investigacao: Jogador saiu do raio
    Alerta --> Combate: Jogador no raio de ataque
    Investigacao --> Ocioso: Tempo limite ou não encontrado
    Investigacao --> Combate: Jogador encontrado
    Combate --> Fuga: HP < threshold (ex: 30%)
    Combate --> [*]: HP <= 0 (Morte)
    Fuga --> Ocioso: Distância segura alcançada
    Fuga --> Combate: Jogador persegue (raio menor)
    
    note right of Alerta
        Gatilho: DistanceToPlayer < DetectionRadius
    end note
    
    note right of Combate
        Gatilho: DistanceToPlayer < AttackRange
    end note
    
    note right of Fuga
        Gatilho: HP < (MaxHP * 0.3)
    end note
```

---

## 📝 Pseudocódigo FSM Completa (Alinhado com Compêndio)

```
CLASS AIStateMachine
    State CurrentState = IDLE
    Character Owner
    Character PlayerTarget
    
    FUNCTION Update()
        SWITCH CurrentState
            CASE IDLE:
                IF DetectPlayer(DetectionRadius) THEN
                    CurrentState = ALERT
                    PlaySound("Alert")
                    StartInvestigation()
                END IF
                
            CASE ALERT:
                Distance = CalculateDistance(Owner.Position, PlayerTarget.Position)
                
                IF Distance < AttackRange THEN
                    CurrentState = COMBAT
                    StartCombat()
                ELSE IF Distance > DetectionRadius THEN
                    CurrentState = INVESTIGATE
                    StartInvestigation()
                ELSE
                    // Manter alerta, seguir jogador
                    MoveTowards(PlayerTarget.Position)
                END IF
                
            CASE INVESTIGATE:
                IF TimeSinceAlert > InvestigationTimeout THEN
                    CurrentState = IDLE
                ELSE IF DetectPlayer(DetectionRadius) THEN
                    CurrentState = COMBAT
                    StartCombat()
                ELSE
                    // Continuar investigando última posição conhecida
                    MoveTowards(LastKnownPlayerPosition)
                END IF
                
            CASE COMBAT:
                AttackPlayer()
                
                IF Owner.HP < (Owner.MaxHP * FleeThreshold) THEN
                    CurrentState = FLEE
                    StartFleeing()
                ELSE IF Owner.HP <= 0 THEN
                    Die()
                END IF
                
            CASE FLEE:
                Distance = CalculateDistance(Owner.Position, PlayerTarget.Position)
                
                IF Distance > SafeDistance THEN
                    CurrentState = IDLE
                ELSE IF Distance < ChaseDistance THEN
                    // Jogador persegue, voltar ao combate
                    CurrentState = COMBAT
                    StartCombat()
                ELSE
                    // Continuar fugindo
                    MoveAwayFrom(PlayerTarget.Position)
                END IF
        END SWITCH
    END FUNCTION
END CLASS
```

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Todos os estados implementados
- [ ] Transições entre estados funcionam
- [ ] Testes passam

**Validação:** FSM deve funcionar com todos os estados (Ocioso, Alerta, Investigação, Combate, Fuga) e transições corretas.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 12.2:** IA de Combate
- **Ciclo 12.3:** IA de Patrulha

---

**Última atualização:** 2024-12-27


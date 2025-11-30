# Ciclo 4.4: Inimigo Goblin MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica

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
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar Character Blueprint para Goblin
  - Configurar mesh básico
  - Adicionar componentes
  - Verificar Blueprint

- [ ] **4.4.2** Configurar stats D&D (HP, AC, Attack) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Configurar HP (7)
  - Configurar AC (15)
  - Configurar Attack (+4 to hit, 1d6+2 dano)
  - Verificar stats

- [ ] **4.4.3** Implementar IA básica FSM (Ocioso → Alerta → Combate) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar FSM básica
  - Implementar estado Ocioso
  - Implementar estado Alerta
  - Implementar estado Combate
  - Implementar transições
  - Testar FSM

- [ ] **4.4.4** Implementar pathfinding básico (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Configurar NavMesh
  - Implementar movimento para alvo
  - Testar pathfinding
  - Verificar pathfinding

- [ ] **4.4.5** Testar comportamento (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Testar estados da FSM
  - Testar pathfinding
  - Testar combate
  - Verificar que tudo funciona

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


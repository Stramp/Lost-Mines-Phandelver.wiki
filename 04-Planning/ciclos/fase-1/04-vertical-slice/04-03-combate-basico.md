# Ciclo 4.3: Sistema de Combate Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica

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
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar função AttackMelee()
  - Implementar detecção de alvo
  - Implementar range de ataque
  - Verificar função

- [ ] **4.3.2** Implementar cálculo de dano básico (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Implementar cálculo de dano (1dX + modificador)
  - Implementar rolagem de dados
  - Integrar com Ability Modifiers
  - Testar cálculo

- [ ] **4.3.3** Implementar sistema de HP (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Adicionar HP ao Character
  - Adicionar MaxHP
  - Implementar TakeDamage()
  - Implementar verificação de morte (HP <= 0)
  - Testar HP

- [ ] **4.3.4** Adicionar feedback visual básico (HP bar) (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar Widget de HP bar
  - Implementar visualização de HP
  - Atualizar HP bar quando HP muda
  - Testar HP bar

- [ ] **4.3.5** Testar combate básico (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Testar ataque melee
  - Testar cálculo de dano
  - Testar sistema de HP
  - Testar feedback visual
  - Verificar que tudo funciona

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


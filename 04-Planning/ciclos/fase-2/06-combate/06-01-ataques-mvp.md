# Ciclo 6.1: Sistema de Ataques MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica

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
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Criar enum de tipos de ataque
  - Criar estrutura de dados
  - Verificar estrutura

- [ ] **6.1.2** Implementar cooldowns baseados em rounds (2h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Implementar sistema de rounds
  - Implementar cooldowns por tipo de ataque
  - Testar cooldowns
  - Verificar cooldowns

- [ ] **6.1.3** Implementar cálculo de to-hit (d20 + modifiers) (2h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Implementar rolagem d20
  - Adicionar modificadores (STR/DEX + proficiência)
  - Testar cálculo
  - Verificar cálculo

- [ ] **6.1.4** Implementar cálculo de dano (2h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Implementar rolagem de dados de dano
  - Adicionar modificadores
  - Testar cálculo
  - Verificar cálculo

- [ ] **6.1.5** Testar ataques (1h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Testar ataques melee
  - Testar ataques ranged
  - Testar cooldowns
  - Verificar que tudo funciona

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


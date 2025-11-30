# Ciclo 14.1: Sistema de XP por Encontro

**Fase:** 2 - Meio  
**Categoria:** 14. Sistema de Progressão e XP  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** progressao, xp, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de XP por encontro baseado em CR e quests fixas.
>
> **Critério de Sucesso:** Sistema calcula e distribui XP corretamente por encontro e quests.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 5.2 (Data Table de Inimigos/Bestiário MVP)
> - Ciclo 11.6 (Sistema de Recompensas de Quest MVP)

>___
</details>

---

## 🎯 MVP: Sistema de XP por Encontro Funcional

### Micro-Tarefas

- [ ] **14.1.1** Implementar cálculo baseado em CR (3h)
  - Calcular XP baseado em CR do inimigo
  - Aplicar multiplicadores por número de inimigos
  - Testar cálculo
  - Verificar cálculo

- [ ] **14.1.2** Implementar XP por quests fixas (2h)
  - Aplicar XP fixa de quests
  - Testar XP de quests
  - Verificar XP de quests

- [ ] **14.1.3** Testar XP por encontro (1h)
  - Testar cálculo por CR
  - Testar XP de quests
  - Verificar que tudo funciona

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (se aplicável)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Documentação Relacionada](02-TDD/...) - Descrição
- [GDD: Documentação Relacionada](01-GDD/...) - Descrição (se aplicável)

**Ação:** Atualizar documentos acima ao completar este ciclo.
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Cálculo baseado em CR funciona
- [ ] XP por quests fixas funciona
- [ ] Testes passam

**Validação:** Sistema deve calcular e distribuir XP corretamente por encontro e quests.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 14.2:** Sistema de XP por Nível
- **Ciclo 14.3:** Sistema de Level Up Automático

---

**Última atualização:** 2024-12-27


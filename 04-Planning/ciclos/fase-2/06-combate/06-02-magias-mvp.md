# Ciclo 6.2: Sistema de Magias MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** combate, spellcasting, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema básico de magias com spell slots e cantrips.
>
> **Critério de Sucesso:** Sistema gerencia spell slots, cantrips e cooldowns de magias.
>
> **Tempo Estimado:** 8-10 horas
>
> **Dependências:** 
> - Ciclo 5.1 (Data Table de Magias MVP)
> - Ciclo 9.1 (Sistema de Spell Slots por Nível MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Magias Funcional

### Micro-Tarefas

- [ ] **6.2.1** Implementar spell slots por nível (2h)
  - Carregar spell slots da Data Table
  - Implementar gerenciamento de slots
  - Testar spell slots
  - Verificar spell slots

- [ ] **6.2.2** Implementar cantrips (sem limite) (1h)
  - Implementar sistema de cantrips
  - Implementar sem limite de uso
  - Testar cantrips
  - Verificar cantrips

- [ ] **6.2.3** Implementar cooldowns de magias (2h)
  - Implementar cooldowns por magia
  - Implementar cooldowns baseados em casting time
  - Testar cooldowns
  - Verificar cooldowns

- [ ] **6.2.4** Implementar verificação de spell slots (2h)
  - Verificar slots disponíveis antes de castar
  - Consumir slots ao castar
  - Testar verificação
  - Verificar verificação

- [ ] **6.2.5** Testar sistema de magias (1h)
  - Testar spell slots
  - Testar cantrips
  - Testar cooldowns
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

- [ ] Spell slots por nível implementados
- [ ] Cantrips implementados
- [ ] Cooldowns de magias funcionam
- [ ] Verificação de spell slots funciona
- [ ] Testes passam

**Validação:** Sistema deve gerenciar spell slots corretamente, permitir cantrips sem limite e aplicar cooldowns.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.3:** Sistema de Condições MVP
- **Ciclo 9.2:** Sistema de Preparação de Magias MVP

---

**Última atualização:** 2024-12-27


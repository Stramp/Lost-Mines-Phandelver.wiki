# Ciclo 9.5: Sistema de Concentração MVP

**Fase:** 2 - Meio  
**Categoria:** 9. Sistema de Spellcasting Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** spellcasting, magias, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de concentração D&D 5e (1 magia ativa, quebra por dano).
>
> **Critério de Sucesso:** Sistema permite apenas 1 magia de concentração, quebra por dano (CON save) e por nova concentração.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 6.2 (Sistema de Magias MVP)
> - Ciclo 7.7 (Sistema de Saving Throws Completo)

>___
</details>

---

## 🎯 MVP: Sistema de Concentração Funcional

### Micro-Tarefas

- [ ] **9.5.1** Implementar 1 magia ativa por vez (2h)
  - Detectar magias de concentração
  - Permitir apenas 1 ativa
  - Quebrar anterior ao castar nova
  - Testar limite

- [ ] **9.5.2** Implementar quebra por dano (CON save) (2h)
  - Detectar dano recebido
  - Fazer CON saving throw (DC 10 ou metade do dano)
  - Quebrar concentração se falhar
  - Testar quebra por dano

- [ ] **9.5.3** Implementar quebra por nova concentração (1h)
  - Quebrar concentração anterior ao castar nova
  - Testar quebra
  - Verificar quebra

- [ ] **9.5.4** Testar concentração (1h)
  - Testar limite de 1 magia
  - Testar quebra por dano
  - Testar quebra por nova concentração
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

- [ ] 1 magia ativa por vez funciona
- [ ] Quebra por dano funciona
- [ ] Quebra por nova concentração funciona
- [ ] Testes passam

**Validação:** Sistema deve permitir apenas 1 magia de concentração ativa, quebrar por dano (CON save) e por nova concentração.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 9.6:** Sistema de Spell Save DC MVP
- **Ciclo 9.7:** Sistema de Spell Attack Bonus MVP

---

**Última atualização:** 2024-12-27


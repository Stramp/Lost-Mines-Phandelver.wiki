# Ciclo 6.6: Sistema de Vantagem/Desvantagem MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** combate, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de vantagem/desvantagem D&D 5e (rolagem 2d20).
>
> **Critério de Sucesso:** Sistema rola 2d20, escolhe melhor/pior e cancela quando ambos presentes.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** Ciclo 6.1 (Sistema de Ataques MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Vantagem/Desvantagem Funcional

### Micro-Tarefas

- [ ] **6.6.1** Implementar rolagem 2d20 (1h)
  - Implementar função de rolagem dupla
  - Retornar ambos os resultados
  - Testar rolagem
  - Verificar rolagem

- [ ] **6.6.2** Implementar escolha do melhor (vantagem) (1h)
  - Escolher maior valor dos 2d20
  - Aplicar em rolagem de ataque
  - Testar vantagem
  - Verificar vantagem

- [ ] **6.6.3** Implementar escolha do pior (desvantagem) (1h)
  - Escolher menor valor dos 2d20
  - Aplicar em rolagem de ataque
  - Testar desvantagem
  - Verificar desvantagem

- [ ] **6.6.4** Implementar cancelamento (vantagem + desvantagem) (2h)
  - Detectar quando ambos presentes
  - Cancelar ambos (rolagem normal 1d20)
  - Testar cancelamento
  - Verificar cancelamento

- [ ] **6.6.5** Testar vantagem/desvantagem (1h)
  - Testar vantagem
  - Testar desvantagem
  - Testar cancelamento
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

- [ ] Rolagem 2d20 funciona
- [ ] Escolha do melhor (vantagem) funciona
- [ ] Escolha do pior (desvantagem) funciona
- [ ] Cancelamento funciona
- [ ] Testes passam

**Validação:** Sistema deve rolar 2d20, escolher melhor/pior corretamente e cancelar quando ambos presentes.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.7:** Sistema de Death Saving Throws MVP
- **Ciclo 6.8:** Sistema de Ressurreição MVP

---

**Última atualização:** 2024-12-27


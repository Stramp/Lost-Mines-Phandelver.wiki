# Ciclo 6.5: Sistema de Críticos MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** combate, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de críticos D&D 5e (natural 20 = crítico, natural 1 = falha).
>
> **Critério de Sucesso:** Sistema detecta críticos e falhas críticas e calcula dano corretamente.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** Ciclo 6.1 (Sistema de Ataques MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Críticos Funcional

### Micro-Tarefas

- [ ] **6.5.1** Implementar detecção de d20 natural 20 (1h)
  - Detectar rolagem natural 20
  - Marcar como crítico
  - Testar detecção
  - Verificar detecção

- [ ] **6.5.2** Implementar detecção de d20 natural 1 (1h)
  - Detectar rolagem natural 1
  - Marcar como falha crítica
  - Testar detecção
  - Verificar detecção

- [ ] **6.5.3** Implementar cálculo de dano crítico (dobro de dados) (2h)
  - Implementar dobro de dados de dano
  - Aplicar modificadores normalmente
  - Testar cálculo
  - Verificar cálculo

- [ ] **6.5.4** Implementar falha crítica (1h)
  - Implementar efeitos de falha crítica
  - Testar falha
  - Verificar falha

- [ ] **6.5.5** Testar críticos (1h)
  - Testar críticos (natural 20)
  - Testar falhas (natural 1)
  - Testar cálculo de dano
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

- [ ] Detecção de natural 20 funciona
- [ ] Detecção de natural 1 funciona
- [ ] Cálculo de dano crítico funciona
- [ ] Falha crítica funciona
- [ ] Testes passam

**Validação:** Sistema deve detectar natural 20 (crítico = dobro de dados) e natural 1 (falha crítica) corretamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.6:** Sistema de Vantagem/Desvantagem MVP
- **Ciclo 6.7:** Sistema de Death Saving Throws MVP

---

**Última atualização:** 2024-12-27


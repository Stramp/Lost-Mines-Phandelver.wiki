# Ciclo 6.3: Sistema de Condições MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** combate, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de condições D&D 5e (Poisoned, Stunned, etc.).
>
> **Critério de Sucesso:** Sistema aplica, gerencia duração e remove condições corretamente.
>
> **Tempo Estimado:** 8-10 horas
>
> **Dependências:** Ciclo 6.1 (Sistema de Ataques MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Condições Funcional

### Micro-Tarefas

- [ ] **6.3.1** Criar estrutura de condições (enum/struct) (2h)
  - Criar enum de condições D&D 5e
  - Criar struct de condição (tipo, duração, etc.)
  - Verificar estrutura

- [ ] **6.3.2** Implementar aplicação de condições (2h)
  - Implementar função ApplyCondition()
  - Implementar stack de condições
  - Testar aplicação
  - Verificar aplicação

- [ ] **6.3.3** Implementar duração e remoção (2h)
  - Implementar contador de duração
  - Implementar remoção automática
  - Implementar remoção manual
  - Testar duração

- [ ] **6.3.4** Implementar efeitos por condição (2h)
  - Implementar efeitos de cada condição
  - Implementar modificadores
  - Testar efeitos
  - Verificar efeitos

- [ ] **6.3.5** Testar condições (1h)
  - Testar aplicação
  - Testar duração
  - Testar efeitos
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

- [ ] Estrutura de condições criada
- [ ] Aplicação de condições funciona
- [ ] Duração e remoção funcionam
- [ ] Efeitos por condição funcionam
- [ ] Testes passam

**Validação:** Sistema deve aplicar condições, gerenciar duração e aplicar efeitos corretamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.4:** Sistema de Tipos de Dano MVP
- **Ciclo 6.5:** Sistema de Críticos MVP

---

**Última atualização:** 2024-12-27


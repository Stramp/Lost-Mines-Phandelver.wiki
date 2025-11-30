# Ciclo 8.2: Sistema de Cálculo de AC Completo

**Fase:** 2 - Meio  
**Categoria:** 8. Sistema de Equipamentos e Inventário  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** equipamento, inventario, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo completo de AC D&D 5e (base, armaduras, escudo, todas as regras).
>
> **Critério de Sucesso:** AC calcula corretamente com todas as regras D&D 5e (base, armaduras leves/médias/pesadas, escudo).
>
> **Tempo Estimado:** 8-10 horas
>
> **Dependências:** 
> - Ciclo 3.5 (AC Base MVP)
> - Ciclo 8.1 (Sistema de Equipamento Completo)

>___
</details>

---

## 🎯 MVP: Sistema de Cálculo de AC Completo Funcional

### Micro-Tarefas

- [ ] **8.2.1** Implementar AC base (10 + DEX) (1h)
  - Implementar cálculo base
  - Testar cálculo
  - Verificar cálculo

- [ ] **8.2.2** Implementar AC com armadura (3h)
  - Implementar armaduras leves (DEX modifier)
  - Implementar armaduras médias (DEX modifier limitado)
  - Implementar armaduras pesadas (sem DEX modifier)
  - Testar armaduras

- [ ] **8.2.3** Implementar AC com escudo (+2) (1h)
  - Adicionar +2 quando escudo equipado
  - Testar escudo
  - Verificar escudo

- [ ] **8.2.4** Implementar todas as regras D&D 5e (2h)
  - Implementar regras especiais
  - Implementar edge cases
  - Testar todas as regras
  - Verificar regras

- [ ] **8.2.5** Testar cálculo de AC (1h)
  - Testar todas as combinações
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

- [ ] AC base funciona
- [ ] AC com armadura funciona
- [ ] AC com escudo funciona
- [ ] Todas as regras D&D 5e implementadas
- [ ] Testes passam

**Validação:** AC deve calcular corretamente seguindo todas as regras D&D 5e para diferentes tipos de armaduras.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 8.3:** Sistema de Propriedades de Armas
- **Ciclo 8.4:** Sistema de Capacidade de Carga

---

**Última atualização:** 2024-12-27


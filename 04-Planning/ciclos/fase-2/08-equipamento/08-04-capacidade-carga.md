# Ciclo 8.4: Sistema de Capacidade de Carga

**Fase:** 2 - Meio  
**Categoria:** 8. Sistema de Equipamentos e Inventário  
**Status:** ⏳ Pendente  
**Prioridade:** 🟢 Baixa
**Milestone:** Fase 2: Meio
**Label:** equipamento, inventario, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de capacidade de carga D&D 5e (STR × 15 lbs).
>
> **Critério de Sucesso:** Sistema calcula capacidade, verifica peso e detecta sobrecarga.
>
> **Tempo Estimado:** 4-6 horas
>
> **Dependências:** 
> - Ciclo 4.7 (Sistema de Inventário Básico MVP)
> - Ciclo 3.3 (Ability Modifiers MVP) ✅

>___
</details>

---

## 🎯 MVP: Sistema de Capacidade de Carga Funcional

### Micro-Tarefas

- [ ] **8.4.1** Implementar cálculo (STR × 15 lbs) (1h)
  - Calcular capacidade base
  - Testar cálculo
  - Verificar cálculo

- [ ] **8.4.2** Implementar peso de itens (1h)
  - Carregar peso da Data Table
  - Calcular peso total do inventário
  - Testar peso
  - Verificar peso

- [ ] **8.4.3** Implementar verificação de sobrecarga (1h)
  - Verificar se peso > capacidade
  - Aplicar penalidades se sobrecarregado
  - Testar verificação
  - Verificar verificação

- [ ] **8.4.4** Testar capacidade de carga (1h)
  - Testar cálculo
  - Testar peso
  - Testar sobrecarga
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

- [ ] Cálculo de capacidade funciona
- [ ] Peso de itens funciona
- [ ] Verificação de sobrecarga funciona
- [ ] Testes passam

**Validação:** Sistema deve calcular capacidade (STR × 15), verificar peso e detectar sobrecarga corretamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 8.5:** Sistema de Moedas
- **Ciclo 8.6:** Sistema de Itens Consumíveis

---

**Última atualização:** 2024-12-27


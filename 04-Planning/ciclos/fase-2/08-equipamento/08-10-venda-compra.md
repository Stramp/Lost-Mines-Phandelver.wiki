# Ciclo 8.10: Sistema de Venda/Compra

**Fase:** 2 - Meio  
**Categoria:** 8. Sistema de Equipamentos e Inventário  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** equipamento, inventario, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de comércio com NPCs (compra e venda de itens).
>
> **Critério de Sucesso:** Sistema permite comprar e vender itens com preços base D&D 5e.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 8.5 (Sistema de Moedas)
> - Ciclo 5.4 (Data Table de NPCs MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Venda/Compra Funcional

### Micro-Tarefas

- [ ] **8.10.1** Criar sistema de comerciantes (2h)
  - Criar estrutura de comerciante
  - Definir inventário de comerciante
  - Verificar estrutura

- [ ] **8.10.2** Implementar preços base D&D 5e (1h)
  - Carregar preços da Data Table
  - Aplicar preços base
  - Verificar preços

- [ ] **8.10.3** Implementar compra de itens (2h)
  - Implementar função BuyItem()
  - Validar moedas suficientes
  - Adicionar ao inventário
  - Remover moedas
  - Testar compra

- [ ] **8.10.4** Implementar venda de itens (2h)
  - Implementar função SellItem()
  - Validar item no inventário
  - Remover do inventário
  - Adicionar moedas (metade do preço)
  - Testar venda

- [ ] **8.10.5** Testar comércio (1h)
  - Testar compra
  - Testar venda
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

- [ ] Sistema de comerciantes criado
- [ ] Preços base funcionam
- [ ] Compra de itens funciona
- [ ] Venda de itens funciona
- [ ] Testes passam

**Validação:** Sistema deve permitir comprar e vender itens com preços corretos (venda = metade do preço de compra).

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 9.1:** Sistema de Spell Slots por Nível MVP
- **Ciclo 9.2:** Sistema de Preparação de Magias MVP

---

**Última atualização:** 2024-12-27


# Ciclo 4.7: Sistema de Inventário Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, inventario, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de inventário (coletar, visualizar, equipar).
>
> **Critério de Sucesso:** Sistema permite coletar itens, visualizar inventário e equipar básico.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 2.6 (Data Table de Itens Básicos) ✅
> - Ciclo 4.5 (Sistema de Interação Básico MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Inventário Básico Funcional

### Micro-Tarefas

- [ ] **4.7.1** Criar estrutura de inventário (TArray de itens) (1h)
  - Criar estrutura de dados
  - Implementar TArray de itens
  - Verificar estrutura

- [ ] **4.7.2** Implementar coletar item (1h)
  - Implementar função CollectItem()
  - Adicionar item ao inventário
  - Testar coleta
  - Verificar coleta

- [ ] **4.7.3** Criar Widget de inventário básico (2h)
  - Criar Widget Blueprint
  - Adicionar lista de itens
  - Adicionar visualização básica
  - Verificar Widget

- [ ] **4.7.4** Implementar visualizar itens (1h)
  - Implementar exibição de itens
  - Mostrar nome e quantidade
  - Testar visualização
  - Verificar visualização

- [ ] **4.7.5** Implementar equipar básico (1h)
  - Implementar função EquipItem()
  - Validar slot
  - Testar equipamento
  - Verificar equipamento

- [ ] **4.7.6** Testar inventário (1h)
  - Testar coleta
  - Testar visualização
  - Testar equipamento
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de inventário funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Inventário](01-GDD/02-mecanicas/inventario) - Sistema de inventário
- [GDD: Equipamentos](01-GDD/02-mecanicas/equipamentos) - Sistema de equipamentos
- [GDD: UI/UX - Inventário](01-GDD/07-ui-ux) - Interface de inventário
- [TDD: Inventário](02-TDD/01-arquitetura/sistemas) - Sistema técnico de inventário

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Coleta de Item - Descrição Técnica:**

- **Objeto:** Item (ItemActor) no chão com ItemData
- **Estado Inicial:** Item visível no chão, highlight desativado
- **Ação do Jogador:** Pressionar tecla 'E' próximo ao item (raio 2m)
- **Reação do Sistema:**
  1. Verificar range e se inventário tem espaço
  2. Adicionar item ao inventário: `Inventory.AddItem(ItemData)`
  3. Remover item do mundo: `ItemActor.Destroy()`
  4. Tocar som: `PlaySound("ItemPickup.wav")`
  5. Mostrar notificação: `ShowNotification("Item coletado: " + ItemData.Name)`

**Equipar Item - Descrição Técnica:**

- **Objeto:** Item no inventário com tipo Equipável
- **Estado Inicial:** Item no inventário, não equipado
- **Ação do Jogador:** Clicar duas vezes no item (ou arrastar para slot de equipamento)
- **Reação do Sistema:**
  1. Verificar se item é equipável: `IF Item.Type == EQUIPABLE THEN`
  2. Verificar slot disponível: `IF EquipmentSlot[Item.Slot] == NULL THEN`
  3. Equipar item: `Character.EquipItem(Item, Item.Slot)`
  4. Aplicar stats: `Character.ApplyItemStats(Item.Stats)`
  5. Atualizar UI: `UpdateEquipmentUI()`

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Estrutura de inventário criada
- [ ] Coletar item funciona
- [ ] Widget de inventário criado
- [ ] Visualizar itens funciona
- [ ] Equipar básico funciona
- [ ] Testes passam

**Validação:** Sistema deve permitir coletar itens, visualizar inventário e equipar itens básicos.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar organização por categorias
- **Expansão 2:** Adicionar busca/filtro de itens
- **Expansão 3:** Adicionar drag & drop para reorganização
- **Expansão 4:** Adicionar capacidade de carga (peso máximo)

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.8:** Sistema de Save/Load Funcional MVP
- **Ciclo 8.1:** Sistema de Equipamento Completo (Fase 2)

---

**Última atualização:** 2024-12-27


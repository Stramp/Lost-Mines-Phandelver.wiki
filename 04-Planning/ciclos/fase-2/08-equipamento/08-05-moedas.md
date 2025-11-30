# Ciclo 8.5: Sistema de Moedas

**Fase:** 2 - Meio  
**Categoria:** 8. Sistema de Equipamentos e Inventário  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** equipamento, inventario, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de moedas D&D 5e (CP, SP, GP) com conversão automática.
>
> **Critério de Sucesso:** Sistema gerencia moedas, converte automaticamente e permite adicionar/remover.
>
> **Tempo Estimado:** 4-6 horas
>
> **Dependências:** Ciclo 4.7 (Sistema de Inventário Básico MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Moedas Funcional

### Micro-Tarefas

- [ ] **8.5.1** Criar estrutura de moedas (CP, SP, GP) (1h)
  - Criar estrutura de dados
  - Definir tipos de moedas
  - Verificar estrutura

- [ ] **8.5.2** Implementar conversão automática (2h)
  - Implementar conversão CP → SP → GP
  - Converter automaticamente quando necessário
  - Testar conversão
  - Verificar conversão

- [ ] **8.5.3** Implementar adicionar/remover moedas (1h)
  - Implementar AddCoins()
  - Implementar RemoveCoins()
  - Testar funções
  - Verificar funções

- [ ] **8.5.4** Testar sistema de moedas (1h)
  - Testar conversão
  - Testar adicionar/remover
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

- [ ] Estrutura de moedas criada
- [ ] Conversão automática funciona
- [ ] Adicionar/remover moedas funciona
- [ ] Testes passam

**Validação:** Sistema deve gerenciar moedas corretamente com conversão automática (10 CP = 1 SP, 10 SP = 1 GP).

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 8.6:** Sistema de Itens Consumíveis
- **Ciclo 8.7:** UI de Inventário Completa

---

**Última atualização:** 2024-12-27


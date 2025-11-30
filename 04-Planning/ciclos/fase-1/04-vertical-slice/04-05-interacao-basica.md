# Ciclo 4.5: Sistema de Interação Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de interação com objetos (portas, baús).
>
> **Critério de Sucesso:** Sistema permite interagir com portas e baús com feedback visual.
>
> **Tempo Estimado:** 5-7 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 1.7 (Sistema de Input MVP)
> - Ciclo 4.2 (Personagem Controlável MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Interação Básico Funcional

### Micro-Tarefas

- [ ] **4.5.1** Criar interface IInteractable (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar interface IInteractable
  - Definir função Interact()
  - Verificar interface

- [ ] **4.5.2** Implementar interação com porta (abre/fecha) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar classe Porta implementando IInteractable
  - Implementar lógica de abrir/fechar
  - Adicionar animação básica
  - Testar interação

- [ ] **4.5.3** Implementar interação com baú (abre/coleta item) (2h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Criar classe Baú implementando IInteractable
  - Implementar lógica de abrir
  - Implementar coleta de item
  - Testar interação

- [ ] **4.5.4** Adicionar feedback visual (highlight) (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Implementar highlight quando próximo
  - Adicionar indicador visual
  - Testar feedback
  - Verificar visual

- [ ] **4.5.5** Testar interações (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** vertical-slice, gameplay, prioridade-alta
  - Testar interação com porta
  - Testar interação com baú
  - Testar feedback visual
  - Verificar que tudo funciona

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Interface IInteractable criada
- [ ] Interação com porta funciona
- [ ] Interação com baú funciona
- [ ] Feedback visual funciona
- [ ] Testes passam

**Validação:** Sistema deve permitir interagir com objetos próximos, com feedback visual claro.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar mais tipos de interação (alavancas, botões, switches)
- **Expansão 2:** Adicionar interações condicionais (ex: porta trancada requer chave)
- **Expansão 3:** Adicionar feedback sonoro para interações

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.6:** Sistema de Diálogo Básico MVP
- **Ciclo 4.7:** Sistema de Inventário Básico MVP

---

**Última atualização:** 2024-12-27


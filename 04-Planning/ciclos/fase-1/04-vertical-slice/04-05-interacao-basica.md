# Ciclo 4.5: Sistema de Interação Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, combate, prioridade-alta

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
  - Criar interface IInteractable
  - Definir função Interact()
  - Verificar interface

- [ ] **4.5.2** Implementar interação com porta (abre/fecha) (2h)
  - Criar classe Porta implementando IInteractable
  - Implementar lógica de abrir/fechar
  - Adicionar animação básica
  - Testar interação

- [ ] **4.5.3** Implementar interação com baú (abre/coleta item) (2h)
  - Criar classe Baú implementando IInteractable
  - Implementar lógica de abrir
  - Implementar coleta de item
  - Testar interação

- [ ] **4.5.4** Adicionar feedback visual (highlight) (1h)
  - Implementar highlight quando próximo
  - Adicionar indicador visual
  - Testar feedback
  - Verificar visual

- [ ] **4.5.5** Testar interações (1h)
  - Testar interação com porta
  - Testar interação com baú
  - Testar feedback visual
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de interação funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Física e Interação](01-GDD/02-mecanicas/fisica-interacao) - Sistema de interação
- [TDD: Interação](02-TDD/01-arquitetura/sistemas) - Sistema de interação técnico
- [GDD: UI/UX - Feedback](01-GDD/07-ui-ux/feedback-visual) - Feedback visual

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Interação com Porta - Descrição Técnica:**

- **Objeto:** Porta (DoorActor) com estado Aberta/Fechada
- **Estado Inicial:** Porta fechada, highlight desativado
- **Ação do Jogador:** Pressionar tecla 'E' dentro do raio de interação (2m)
- **Reação do Sistema:**
  1. Verificar se jogador está no range: `IF Distance < 2.0m THEN`
  2. Ativar highlight: `Door.SetHighlight(true)`
  3. Mostrar prompt: `ShowPrompt("Pressione E para abrir")`
  4. Se tecla 'E' pressionada:
     - Tocar som: `PlaySound("DoorOpen.wav")`
     - Mudar estado: `Door.State = OPEN`
     - Executar animação: `Door.PlayAnimation("Open")`
     - Desativar colisão: `Door.SetCollisionEnabled(false)`

**Interação com Baú - Descrição Técnica:**

- **Objeto:** Baú (ChestActor) com estado Aberto/Fechado e inventário
- **Estado Inicial:** Baú fechado, highlight desativado
- **Ação do Jogador:** Pressionar tecla 'E' dentro do raio de interação (2m)
- **Reação do Sistema:**
  1. Verificar range e se baú está fechado
  2. Ativar highlight e mostrar prompt
  3. Se tecla 'E' pressionada:
     - Tocar som: `PlaySound("ChestOpen.wav")`
     - Mudar estado: `Chest.State = OPEN`
     - Abrir inventário: `OpenInventory(Chest.Items)`
     - Permitir coleta de itens

---

## 📊 Fluxograma de Interação (Alinhado com Compêndio)

```mermaid
graph TD
    A[Jogador Próximo ao Objeto] --> B{Objeto Interagível?}
    B -->|Não| C[Nenhuma Ação]
    B -->|Sim| D[Ativar Highlight]
    D --> E[Mostrar Prompt 'E']
    E --> F{Jogador Pressiona 'E'?}
    F -->|Não| G[Manter Highlight]
    F -->|Sim| H{Tipo de Objeto?}
    H -->|Porta| I[Abrir Porta]
    H -->|Baú| J[Abrir Inventário]
    H -->|Item| K[Coletar Item]
    I --> L[Atualizar Estado]
    J --> L
    K --> L
    L --> M[Desativar Highlight]
    G --> F
```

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


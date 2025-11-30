# Ciclo 4.6: Sistema de Diálogo Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, dialogos, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de diálogo com árvore simples e 1 NPC.
>
> **Critério de Sucesso:** Sistema permite diálogo com NPC, exibe texto e botões de escolha.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 4.5 (Sistema de Interação Básico MVP)
> - Ciclo 5.4 (Data Table de NPCs MVP) - ou criar estrutura básica primeiro

>___
</details>

---

## 🎯 MVP: Sistema de Diálogo Básico Funcional

### Micro-Tarefas

- [ ] **4.6.1** Criar estrutura de diálogo (árvore simples) (2h)
  - Criar estrutura de nós de diálogo
  - Implementar árvore básica
  - Verificar estrutura

- [ ] **4.6.2** Criar Widget de diálogo básico (2h)
  - Criar Widget Blueprint
  - Adicionar texto do diálogo
  - Adicionar botões de escolha
  - Verificar Widget

- [ ] **4.6.3** Implementar 1 NPC com 1 diálogo (1h)
  - Criar NPC básico
  - Criar diálogo simples
  - Integrar com NPC
  - Verificar integração

- [ ] **4.6.4** Adicionar botões de escolha (1h)
  - Implementar botões dinâmicos
  - Implementar callbacks
  - Testar escolhas
  - Verificar escolhas

- [ ] **4.6.5** Testar diálogo (1h)
  - Testar interação com NPC
  - Testar exibição de diálogo
  - Testar escolhas
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de diálogo funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Diálogos](01-GDD/02-mecanicas/dialogos) - Sistema de diálogos
- [GDD: Narrativa](01-GDD/04-narrativa) - Integração com narrativa
- [TDD: Diálogos](02-TDD/01-arquitetura/sistemas) - Sistema técnico de diálogos

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Interação com NPC - Descrição Técnica:**

- **Objeto:** NPC (NPCActor) com componente DialogueComponent
- **Estado Inicial:** NPC em estado Idle, diálogo não iniciado
- **Ação do Jogador:** Pressionar tecla 'E' próximo ao NPC (raio 2m)
- **Reação do Sistema:**
  1. Verificar range: `IF Distance < 2.0m THEN`
  2. Ativar highlight: `NPC.SetHighlight(true)`
  3. Mostrar prompt: `ShowPrompt("Pressione E para falar")`
  4. Se tecla 'E' pressionada:
     - Abrir Widget de Diálogo: `OpenDialogueWidget(NPC.DialogueData)`
     - Exibir primeira linha: `DisplayDialogueLine(NPC.DialogueData.StartNode)`
     - Mostrar opções: `DisplayChoices(NPC.DialogueData.Choices)`
     - Pausar gameplay: `SetGamePaused(true)`

---

## 📊 Fluxograma de Diálogo (Alinhado com Compêndio)

```mermaid
graph TD
    A[Jogador Próximo ao NPC] --> B[Ativar Highlight]
    B --> C[Mostrar Prompt 'E']
    C --> D{Jogador Pressiona 'E'?}
    D -->|Não| E[Manter Highlight]
    D -->|Sim| F[Abrir Widget de Diálogo]
    F --> G[Exibir Linha de Diálogo]
    G --> H[Mostrar Opções]
    H --> I{Jogador Escolhe Opção?}
    I -->|Opção 1| J[Carregar Próximo Nó]
    I -->|Opção 2| K[Carregar Próximo Nó]
    I -->|Fechar| L[Fechar Widget]
    J --> G
    K --> G
    L --> M[Retomar Gameplay]
    E --> D
```

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Estrutura de diálogo criada
- [ ] Widget de diálogo criado
- [ ] NPC com diálogo implementado
- [ ] Botões de escolha funcionam
- [ ] Testes passam

**Validação:** Sistema deve permitir iniciar diálogo com NPC, exibir texto e escolher opções.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar diálogos ramificados complexos
- **Expansão 2:** Adicionar condições de diálogo (ex: quest completa, item possuído)
- **Expansão 3:** Adicionar sistema de reputação afetando diálogos

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.7:** Sistema de Inventário Básico MVP
- **Ciclo 11.1:** Sistema de Diálogos Ramificados (Fase 2)

---

**Última atualização:** 2024-12-27


# Ciclo 4.10: Teste Completo da Vertical Slice

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, mapa, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Validar que todos os sistemas funcionam juntos em uma vertical slice completa.
>
> **Critério de Sucesso:** Fluxo completo funciona: entrar → combate → diálogo → item → save.
>
> **Tempo Estimado:** 8-12 horas (soma das micro-tarefas: 10h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Todos os ciclos anteriores da Fase 1 (4.1 a 4.9)
> - Ciclo 1.6 (Save/Load) ✅
> - Ciclo 1.7 (Input) ✅
> - Ciclo 1.8 (Câmera) ✅

>___
</details>

---

## 🎯 MVP: Vertical Slice Funcional Completa

### Micro-Tarefas

- [ ] **4.10.1** Criar cena completa (mapa + personagem + inimigo + NPC) (3h)
  - Integrar todos os elementos em uma cena
  - Posicionar personagem
  - Posicionar inimigo (Goblin)
  - Posicionar NPC
  - Posicionar baú com item
  - Verificar que tudo está na cena

- [ ] **4.10.2** Testar fluxo completo: entrar → combate → diálogo → item → save (2h)
  - Testar entrada na área
  - Testar combate com Goblin
  - Testar diálogo com NPC
  - Testar coleta de item
  - Testar save/load
  - Verificar que fluxo funciona

- [ ] **4.10.3** Validar todos os sistemas integrados (2h)
  - Validar sistema de combate
  - Validar sistema de diálogo
  - Validar sistema de inventário
  - Validar sistema de save/load
  - Validar sistema de input
  - Validar câmera
  - Verificar integração

- [ ] **4.10.4** Documentar problemas encontrados (1h)
  - Listar bugs encontrados
  - Listar problemas de integração
  - Priorizar problemas (crítico, médio, baixo)
  - Documentar em arquivo

- [ ] **4.10.5** Corrigir bugs críticos (2-4h)
  - Corrigir bugs game-breaking
  - Corrigir crashes
  - Corrigir problemas de integração críticos
  - Testar correções
  - Verificar que fluxo funciona após correções

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Vertical Slice completo e funcional
- [ ] Todos os sistemas integrados validados
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Core Loop](01-GDD/02-mecanicas/core-loop) - Loop central de gameplay
- [GDD: Vertical Slice](01-GDD/01-visao-identidade) - Prova de conceito
- [TDD: Integração](02-TDD/01-arquitetura) - Integração de sistemas
- [Roadmap](04-Planning/roadmap/Roadmap) - Status da Fase 1

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📊 Core Loop do Vertical Slice (Alinhado com Compêndio)

```mermaid
graph LR
    A[Explorar Mapa] --> B[Encontrar Inimigo]
    B --> C[Combate]
    C --> D[Derrotar Inimigo]
    D --> E[Coletar Loot]
    E --> F[Melhorar Equipamento]
    F --> G[Falar com NPC]
    G --> H[Receber Quest]
    H --> A
    
    style A fill:#e1f5ff
    style C fill:#fff4e1
    style E fill:#e8f5e9
    style F fill:#f3e5f5
```

**Descrição do Loop:**
1. **Explorar:** Jogador navega pelo mapa básico
2. **Combate:** Encontra e derrota Goblin
3. **Loot:** Coleta itens do inimigo
4. **Progressão:** Equipa itens melhores
5. **Narrativa:** Interage com NPC e recebe quest
6. **Repetir:** Volta ao início com personagem mais forte

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Cena completa criada com todos os elementos
- [ ] Fluxo completo funciona sem crashes
- [ ] Todos os sistemas integrados funcionam
- [ ] Problemas documentados
- [ ] Bugs críticos corrigidos
- [ ] Vertical slice é jogável do início ao fim

**Validação:** 
- Deve ser possível jogar a vertical slice completa sem crashes
- Todos os sistemas devem funcionar integrados
- Save/Load deve funcionar corretamente
- Fluxo deve ser fluido e sem bugs game-breaking

---

## 📋 Checklist de Validação

### Sistemas Integrados

- [ ] Sistema de Input funciona
- [ ] Câmera funciona
- [ ] Movimento do personagem funciona
- [ ] Combate funciona
- [ ] IA do inimigo funciona
- [ ] Diálogo funciona
- [ ] Inventário funciona
- [ ] Save/Load funciona
- [ ] HUD funciona

### Fluxo Completo

- [ ] Entrar na área funciona
- [ ] Combate funciona
- [ ] Diálogo funciona
- [ ] Coleta de item funciona
- [ ] Save funciona
- [ ] Load funciona
- [ ] Continuidade após load funciona

---

## 🔄 Próximos Passos

Após completar este ciclo:

- **Fase 1 completa!** ✅
- **Iniciar Fase 2:** Sistemas Completos
- **Ciclo 5.1:** Data Table de Magias MVP

---

**Última atualização:** 2024-12-27


# Índice de Ciclos de Execução

**Data:** 2024-12-27

**Baseado em:** [Plano de Execução Solo](../plano-execucao-solo) e [Metodologia Personal Kanban + Espiral](../metodologia/personal-kanban-espiral)

**Metodologia:** Personal Kanban + Desenvolvimento em Espiral

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> Este índice organiza todos os ciclos de execução baseados no plano de execução solo, seguindo o padrão **MVP → Teste → Expansão**.
>
> **Estrutura:**
>
> - Cada ciclo agrupa micro-tarefas relacionadas (2-4 horas cada)
> - Cada ciclo tem um critério de sucesso claro
> - Ciclos seguem ordem lógica de dependências
> - WIP limitado a 1-2 tarefas simultâneas
>
> **Total de Ciclos:** ~80+ ciclos organizados em 3 fases
>
> **📊 Relatórios:**
>
> - [Relatório de Análise: Estrutura de Ciclos de Execução](../00%20-%20Executando/relatorio-analise-ciclos) - Análise completa da estrutura e qualidade dos ciclos
>
>___
</details>

---

## 🚀 FASE 1: COMEÇO (Fundação e Vertical Slice)

### 1. Fundação Técnica e Infraestrutura

- [Ciclo 1.1: Setup Projeto](fase-1/01-fundacao/01-01-setup-projeto)
- [Ciclo 1.2: Sistema de Logging MVP](fase-1/01-fundacao/01-02-logging-mvp) ✅
- [Ciclo 1.3: Arquitetura de Componentes MVP](fase-1/01-fundacao/01-03-arquitetura-componentes) ✅
- [Ciclo 1.4: Data Tables Base MVP](fase-1/01-fundacao/01-04-data-tables-base) ✅
- [Ciclo 1.5: Data Assets Base MVP](fase-1/01-fundacao/01-05-data-assets-base) ✅
- [Ciclo 1.6: Sistema de Salvamento MVP](fase-1/01-fundacao/01-06-salvamento-mvp)
- [Ciclo 1.7: Sistema de Input MVP](fase-1/01-fundacao/01-07-input-mvp)
- [Ciclo 1.8: Câmera Top-Down MVP](fase-1/01-fundacao/01-08-camera-topdown)
- [Ciclo 1.9: Sistema de Física MVP](fase-1/01-fundacao/01-09-fisica-mvp)
- [Ciclo 1.10: Sistema de Iluminação MVP](fase-1/01-fundacao/01-10-iluminacao-mvp)

### 2. Data Tables Essenciais (Data-Driven First)

- [Ciclo 2.1: Data Table de Raças MVP](fase-1/02-data-tables/02-01-race-datatable) ✅
- [Ciclo 2.2: Data Table de Classes MVP](fase-1/02-data-tables/02-02-class-datatable) ✅
- [Ciclo 2.3: Data Table de Backgrounds MVP](fase-1/02-data-tables/02-03-background-datatable) ✅
- [Ciclo 2.4: Data Table de Skills MVP](fase-1/02-data-tables/02-04-skill-datatable) ✅
- [Ciclo 2.5: Data Table de Proficiências MVP](fase-1/02-data-tables/02-05-proficiency-datatable) ✅
- [Ciclo 2.6: Data Table de Itens Básicos MVP](fase-1/02-data-tables/02-06-item-datatable) ✅

### 3. Criação de Personagem (MVP) - TDD

- [Ciclo 3.1: Point Buy MVP (TDD)](fase-1/03-criacao-personagem/03-01-point-buy-mvp)
- [Ciclo 3.2: Race Bonus MVP (TDD)](fase-1/03-criacao-personagem/03-02-race-bonus-mvp)
- [Ciclo 3.3: Ability Modifiers MVP (TDD)](fase-1/03-criacao-personagem/03-03-ability-modifiers-mvp) ✅
- [Ciclo 3.4: Proficiency Bonus MVP (TDD)](fase-1/03-criacao-personagem/03-04-proficiency-bonus-mvp) ✅
- [Ciclo 3.5: AC Base MVP (TDD)](fase-1/03-criacao-personagem/03-05-ac-base-mvp)
- [Ciclo 3.6: HP/MaxHP MVP (TDD)](fase-1/03-criacao-personagem/03-06-hp-maxhp-mvp)
- [Ciclo 3.7: UI de Seleção de Raça MVP](fase-1/03-criacao-personagem/03-07-ui-race-selection)
- [Ciclo 3.8: UI de Seleção de Classe MVP](fase-1/03-criacao-personagem/03-08-ui-class-selection)
- [Ciclo 3.9: UI de Seleção de Background MVP](fase-1/03-criacao-personagem/03-09-ui-background-selection)
- [Ciclo 3.10: Tela de Criação Completa MVP](fase-1/03-criacao-personagem/03-10-character-creation-complete)

### 4. Vertical Slice - Cragmaw Hideout

- [Ciclo 4.1: Mapa Básico MVP](fase-1/04-vertical-slice/04-01-mapa-basico)
- [Ciclo 4.2: Personagem Controlável MVP](fase-1/04-vertical-slice/04-02-personagem-controlavel)
- [Ciclo 4.3: Sistema de Combate Básico MVP](fase-1/04-vertical-slice/04-03-combate-basico)
- [Ciclo 4.4: Inimigo Goblin MVP](fase-1/04-vertical-slice/04-04-inimigo-goblin)
- [Ciclo 4.5: Sistema de Interação Básico MVP](fase-1/04-vertical-slice/04-05-interacao-basica)
- [Ciclo 4.6: Sistema de Diálogo Básico MVP](fase-1/04-vertical-slice/04-06-dialogo-basico)
- [Ciclo 4.7: Sistema de Inventário Básico MVP](fase-1/04-vertical-slice/04-07-inventario-basico)
- [Ciclo 4.8: Sistema de Save/Load Funcional MVP](fase-1/04-vertical-slice/04-08-save-load-funcional)
- [Ciclo 4.9: HUD Básico MVP](fase-1/04-vertical-slice/04-09-hud-basico)
- [Ciclo 4.10: Teste Completo da Vertical Slice](fase-1/04-vertical-slice/04-10-vertical-slice-completo)

---

## 🏗️ FASE 2: MEIO (Sistemas Completos)

### 5. Data Tables Completas (Expansão)

- [Ciclo 5.1: Data Table de Magias MVP](fase-2/05-data-tables/05-01-spell-datatable)
- [Ciclo 5.2: Data Table de Inimigos/Bestiário MVP](fase-2/05-data-tables/05-02-enemy-datatable)
- [Ciclo 5.3: Data Table de Quests MVP](fase-2/05-data-tables/05-03-quest-datatable)
- [Ciclo 5.4: Data Table de NPCs MVP](fase-2/05-data-tables/05-04-npc-datatable)
- [Ciclo 5.5: Data Table de Itens Mágicos MVP](fase-2/05-data-tables/05-05-magic-item-datatable)
- [Ciclo 5.6: Data Table de Loot Tables MVP](fase-2/05-data-tables/05-06-loot-table-datatable)

### 6. Sistema de Combate Completo

- [Ciclo 6.1: Sistema de Ataques MVP](fase-2/06-combate/06-01-ataques-mvp)
- [Ciclo 6.2: Sistema de Magias MVP](fase-2/06-combate/06-02-magias-mvp)
- [Ciclo 6.3: Sistema de Condições MVP](fase-2/06-combate/06-03-condicoes-mvp)
- [Ciclo 6.4: Sistema de Tipos de Dano MVP](fase-2/06-combate/06-04-tipos-dano-mvp)
- [Ciclo 6.5: Sistema de Críticos MVP](fase-2/06-combate/06-05-criticos-mvp)
- [Ciclo 6.6: Sistema de Vantagem/Desvantagem MVP](fase-2/06-combate/06-06-vantagem-desvantagem)
- [Ciclo 6.7: Sistema de Death Saving Throws MVP](fase-2/06-combate/06-07-death-saving-throws)
- [Ciclo 6.8: Sistema de Ressurreição MVP](fase-2/06-combate/06-08-ressurreicao-mvp)
- [Ciclo 6.9: Feedback Visual Completo](fase-2/06-combate/06-09-feedback-visual)
- [Ciclo 6.10: Feedback Sonoro Completo](fase-2/06-combate/06-10-feedback-sonoro)

### 7. Sistema de Personagem Completo

- [Ciclo 7.1: Sistema de Level Up MVP](fase-2/07-personagem/07-01-level-up-mvp)
- [Ciclo 7.2: Sistema de ASI MVP](fase-2/07-personagem/07-02-asi-mvp)
- [Ciclo 7.3: Sistema de Features de Classe MVP](fase-2/07-personagem/07-03-features-classe)
- [Ciclo 7.4: Sistema de Multiclassing MVP](fase-2/07-personagem/07-04-multiclassing-mvp)
- [Ciclo 7.5: Sistema de Feats MVP](fase-2/07-personagem/07-05-feats-mvp)
- [Ciclo 7.6: Sistema de Skills Completo](fase-2/07-personagem/07-06-skills-completo)
- [Ciclo 7.7: Sistema de Saving Throws Completo](fase-2/07-personagem/07-07-saving-throws-completo)
- [Ciclo 7.8: Ficha de Personagem Completa (UI)](fase-2/07-personagem/07-08-ficha-completa-ui)
- [Ciclo 7.9: Sistema de Proficiências Completo](fase-2/07-personagem/07-09-proficiencias-completo)
- [Ciclo 7.10: Sistema de Variant Human MVP](fase-2/07-personagem/07-10-variant-human)

### 8-14. Outros Sistemas

*(Ciclos 8-14 serão criados seguindo o mesmo padrão)*

---

## 🎯 FASE 3: FIM (Conteúdo e Polimento)

### 15-22. Conteúdo e Finalização

*(Ciclos 15-22 serão criados seguindo o mesmo padrão)*

---

**Última atualização:** 2024-12-27

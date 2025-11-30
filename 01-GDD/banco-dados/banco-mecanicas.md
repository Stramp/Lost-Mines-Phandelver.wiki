# Banco de Dados: Mecânicas de Jogo

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> Este banco de dados lista todas as mecânicas de jogo planejadas para o projeto, incluindo status, prioridade, estimativa e responsável. Mantém rastreabilidade e facilita planejamento.

>___
</details>

---

## 📋 Estrutura da Tabela

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Colunas do Banco de Dados</b></summary>

> | Coluna | Tipo | Descrição |
> |--------|------|-----------|
> | **Nome da Mecânica** | Texto | Nome descritivo da mecânica |
> | **Status** | Select | Conceito / Em Progresso / Implementado / Bloqueado |
> | **Prioridade** | Select | Alta / Média / Baixa |
> | **Data Table** | Link | Referência ao Data Table técnico (TDD) |
> | **Estimativa** | Texto | Tempo estimado (ex: "2 semanas") |
> | **Responsável** | Texto | Pessoa/equipe responsável |
> | **Dependências** | Relação | Mecânicas que devem ser implementadas antes |
> | **Seção GDD** | Link | Link para seção do GDD relacionada |
> | **Notas** | Texto | Observações e considerações |

>___
</details>

---

## 🎮 Mecânicas de Criação de Personagem

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>👤 Sistema de Fichas</b></summary>

> | Mecânica | Status | Prioridade | Data Table | Estimativa | Responsável | Seção GDD |
> |----------|--------|------------|------------|-------------|-------------|-----------|
> | Ability Scores (Atributos) | ✅ Implementado | Alta | [AbilityScoreDataTable](01-GDD/banco-dados/Content/Data/DataTable/AbilityScoreDataTable.json) | - | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Point Buy System | ✅ Implementado | Alta | - | - | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Raças e Sub-raças | ✅ Implementado | Alta | [RaceDataTable](01-GDD/banco-dados/Content/Data/DataTable/RaceDataTable.json) | - | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Classes e Subclasses | 🔮 Data Table Existe | Alta | [ClassDataTable](01-GDD/banco-dados/Content/Data/DataTable/ClassDataTable%20copy.json) | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Backgrounds | 🔮 Data Table Existe | Alta | [BackgroundDataTable](01-GDD/banco-dados/Content/Data/DataTable/BackgroundDataTable%20copy.json) | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Level Up e ASI | 🔮 Planejado | Alta | - | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Multiclassing | ✅ Implementado | Alta | - | - | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Proficiencies | 🔮 Data Table Existe | Alta | [ProficiencyDataTable](01-GDD/banco-dados/Content/Data/DataTable/ProficiencyDataTable.json) | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Languages | 🔮 Data Table Existe | Média | [LanguageDataTable](01-GDD/banco-dados/Content/Data/DataTable/LanguageDataTable.json) | 3 dias | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Features de Classe | 🔮 Data Table Existe | Alta | [FeatureDataTable](01-GDD/banco-dados/Content/Data/DataTable/FeatureDataTable.json) | 3 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Skills | 🔮 Data Table Existe | Alta | [SkillDataTable](01-GDD/banco-dados/Content/Data/DataTable/SkillDataTable.json) | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Feats | 🔮 Data Table Existe | Média | [FeatDataTable](01-GDD/banco-dados/Content/Data/DataTable/FeatDataTable.json) | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Traits | 🔮 Data Table Existe | Baixa | [TraitDataTable](01-GDD/banco-dados/Content/Data/DataTable/TraitDataTable.json) | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |

>___
</details>

---

## ⚔️ Mecânicas de Combate

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🗡️ Sistema de Combate</b></summary>

> | Mecânica | Status | Prioridade | Data Table | Estimativa | Responsável | Seção GDD |
> |----------|--------|------------|------------|-------------|-------------|-----------|
> | Ataques em Tempo Real | 📝 Conceito | Alta | - | 3 semanas | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Cálculo de Dano | 📝 Conceito | Alta | [DamageTypeDataTable](01-GDD/banco-dados/Content/Data/DataTable/DamageTypeDataTable.json) | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Armor Class (AC) | 📝 Conceito | Alta | - | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Saving Throws | 📝 Conceito | Alta | - | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Condições (Stunned, Paralyzed, etc.) | 🔮 Data Table Existe | Média | [ConditionDataTable](01-GDD/banco-dados/Content/Data/DataTable/ConditionDataTable.json) | 2 semanas | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Critical Hits | 📝 Conceito | Média | - | 3 dias | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Death Saving Throws | 📝 Conceito | Média | - | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Short Rest | 📝 Conceito | Média | - | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |
> | Long Rest | 📝 Conceito | Média | - | 1 semana | - | [Sistema de Combate](01-GDD/banco-dados/01-GDD/02-mecanicas/sistema-combate) |

>___
</details>

---

## ✨ Mecânicas de Spellcasting

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🧙 Magias e Habilidades</b></summary>

> | Mecânica | Status | Prioridade | Data Table | Estimativa | Responsável | Seção GDD |
> |----------|--------|------------|------------|-------------|-------------|-----------|
> | Spells (Magias) | 🔮 Data Table Existe | Alta | [SpellDataTable](01-GDD/banco-dados/Content/Data/DataTable/SpellDataTable%20copy.json) | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Schools (Escolas de Magia) | 🔮 Data Table Existe | Alta | [SpellSchoolDataTable](01-GDD/banco-dados/Content/Data/DataTable/SpellSchoolDataTable%20copy.json) | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Slots | 📝 Conceito | Alta | - | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Preparation | 📝 Conceito | Alta | - | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Cantrips | 📝 Conceito | Alta | - | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Save DC | 📝 Conceito | Alta | - | 3 dias | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Attack Modifier | 📝 Conceito | Alta | - | 3 dias | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Componentes de Magia (V, S, M) | 📝 Conceito | Média | - | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Ritual Casting | 📝 Conceito | Baixa | - | 1 semana | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |
> | Spell Concentration | 📝 Conceito | Média | - | 2 semanas | - | [Sistemas de Personagem](01-GDD/banco-dados/01-GDD/02-mecanicas/sistemas-personagem) |

>___
</details>

---

## 🎒 Mecânicas de Inventário e Equipamentos

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🛡️ Itens e Equipamentos</b></summary>

> | Mecânica | Status | Prioridade | Data Table | Estimativa | Responsável | Seção GDD |
> |----------|--------|------------|------------|-------------|-------------|-----------|
> | Itens (Geral) | 🔮 Data Table Existe | Alta | [ItemDataTable](01-GDD/banco-dados/Content/Data/DataTable/ItemDataTable%20copy.json) | 2 semanas | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Sistema de Inventário Básico | 📝 Conceito | Alta | - | 2 semanas | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Equipar/Desequipar Itens | 📝 Conceito | Alta | - | 1 semana | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Armas (Melee e Ranged) | 📝 Conceito | Alta | - | 2 semanas | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Armaduras (Light, Medium, Heavy) | 📝 Conceito | Alta | - | 2 semanas | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Shields | 📝 Conceito | Média | - | 3 dias | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Itens Mágicos | 📝 Conceito | Média | - | 3 semanas | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Consumíveis (Poções, etc.) | 📝 Conceito | Média | - | 1 semana | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |
> | Carrying Capacity | 📝 Conceito | Baixa | - | 3 dias | - | [Equipamentos](01-GDD/banco-dados/01-GDD/02-mecanicas/equipamentos) |

>___
</details>

---

## 🎮 Mecânicas de Gameplay

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Interação e Exploração</b></summary>

> | Mecânica | Status | Prioridade | Data Table | Estimativa | Responsável | Seção GDD |
> |----------|--------|------------|------------|-------------|-------------|-----------|
> | Movimentação de Personagem | 📝 Conceito | Alta | - | 1 semana | - | [Controles e Inputs](01-GDD/banco-dados/01-GDD/02-mecanicas/controles-inputs) |
> | Câmera Top-Down | 📝 Conceito | Alta | - | 1 semana | - | [Controles e Inputs](01-GDD/banco-dados/01-GDD/02-mecanicas/controles-inputs) |
> | Sistema de Interação (Portas, Baús, NPCs) | 📝 Conceito | Alta | - | 2 semanas | - | [Física e Interação](01-GDD/banco-dados/01-GDD/02-mecanicas/fisica-interacao) |
> | Sistema de Diálogo Básico | 📝 Conceito | Alta | - | 2 semanas | - | [Narrativa](01-GDD/banco-dados/01-GDD/04-narrativa/personagens) |
> | Sistema de Quests | 📝 Conceito | Alta | - | 3 semanas | - | [Narrativa](01-GDD/banco-dados/01-GDD/04-narrativa/sinopse-plot) |
> | Sistema de Save/Load | 📝 Conceito | Alta | - | 2 semanas | - | - |
> | Feedback Visual (Dano Flutuante, Efeitos) | 📝 Conceito | Média | - | 2 semanas | - | [UI/UX](01-GDD/banco-dados/01-GDD/07-ui-ux/feedback-visual) |
> | Feedback Sonoro (SFX) | 📝 Conceito | Média | - | 1 semana | - | [Áudio](01-GDD/banco-dados/01-GDD/08-audio/lista-assets) |

>___
</details>

---

## 📊 Estatísticas do Banco

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📈 Resumo</b></summary>

> **Total de Mecânicas:** ~50+
>
> **Por Status:**
>
> - ✅ Implementado: 4
> - 🔮 Data Table Existe: 12 (estrutura pronta, falta implementação)
> - 🔮 Planejado: 0
> - 📝 Conceito: 34+
>
> **Por Prioridade:**
>
> - Alta: ~30
> - Média: ~15
> - Baixa: ~5
>
> **Data Tables Mapeados:**
>
> - ✅ 12 Data Tables referenciados
> - ⚠️ Alguns Data Tables existem mas mecânica ainda não implementada

>___
</details>

---

## 🔗 Navegação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📖 Links Relacionados</b></summary>

> - [← Voltar ao Índice](01-GDD/banco-dados/01-GDD/banco-dados/index)
> - [Dashboard GDD](01-GDD/banco-dados/01-GDD/dashboard-template)
> - [Banco de Assets](01-GDD/banco-dados/01-GDD/banco-dados/banco-assets)
> - [Banco de Lore & Mundo](01-GDD/banco-dados/01-GDD/banco-dados/banco-lore-mundo)

>___
</details>

---

**Última atualização:** 2024-12-27
**Próxima revisão:** Após completar detalhamento de sistemas core

---

## 🔗 Referências aos Data Tables (TDD)

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Mapeamento GDD ↔ TDD</b></summary>

> Este banco de dados agora inclui referências diretas aos Data Tables técnicos (TDD), permitindo rastreabilidade entre design (GDD) e implementação (TDD).
>
> **Data Tables Disponíveis:**
>
> - [AbilityScoreDataTable](01-GDD/banco-dados/Content/Data/DataTable/AbilityScoreDataTable.json) - Ability Scores
> - [RaceDataTable](01-GDD/banco-dados/Content/Data/DataTable/RaceDataTable.json) - Raças e Sub-raças
> - [ClassDataTable](01-GDD/banco-dados/Content/Data/DataTable/ClassDataTable%20copy.json) - Classes e Subclasses
> - [BackgroundDataTable](01-GDD/banco-dados/Content/Data/DataTable/BackgroundDataTable%20copy.json) - Backgrounds
> - [ProficiencyDataTable](01-GDD/banco-dados/Content/Data/DataTable/ProficiencyDataTable.json) - Proficiencies
> - [LanguageDataTable](01-GDD/banco-dados/Content/Data/DataTable/LanguageDataTable.json) - Languages
> - [FeatureDataTable](01-GDD/banco-dados/Content/Data/DataTable/FeatureDataTable.json) - Features de Classe
> - [SkillDataTable](01-GDD/banco-dados/Content/Data/DataTable/SkillDataTable.json) - Skills
> - [FeatDataTable](01-GDD/banco-dados/Content/Data/DataTable/FeatDataTable.json) - Feats
> - [TraitDataTable](01-GDD/banco-dados/Content/Data/DataTable/TraitDataTable.json) - Traits
> - [SpellDataTable](01-GDD/banco-dados/Content/Data/DataTable/SpellDataTable%20copy.json) - Spells
> - [SpellSchoolDataTable](01-GDD/banco-dados/Content/Data/DataTable/SpellSchoolDataTable%20copy.json) - Escolas de Magia
> - [ItemDataTable](01-GDD/banco-dados/Content/Data/DataTable/ItemDataTable%20copy.json) - Itens
> - [ConditionDataTable](01-GDD/banco-dados/Content/Data/DataTable/ConditionDataTable.json) - Condições de Combate
> - [DamageTypeDataTable](01-GDD/banco-dados/Content/Data/DataTable/DamageTypeDataTable.json) - Tipos de Dano
>
> **📖 Documentação Técnica:**
>
> - [Algoritmos D&D 5e (TDD)](01-GDD/banco-dados/02-TDD/04-regras-dnd/index) - Documentação algorítmica
> - [Arquitetura Técnica](01-GDD/banco-dados/02-TDD/01-arquitetura/principios/architecture) - Como os Data Tables são usados

>___
</details>

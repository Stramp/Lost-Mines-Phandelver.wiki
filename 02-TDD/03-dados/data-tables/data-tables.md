# Data Tables - Documentação Técnica

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v2.0 | 2024-12-27 | Limpeza: removido frontmatter e navegação desnecessária |
| v1.0 | 2024-12-27 | Versão inicial |

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📚 Objetivo</b></summary>

> **Objetivo:** Índice centralizado da documentação técnica de todas as Data Tables do projeto.
>

> **Público-alvo:** Desenvolvedores e designers que precisam trabalhar com dados do jogo.
>
>___
>
> </details>
---

## Data Tables Disponíveis

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Principais (Personagem) - Documentação Completa</b></summary>

> - **[RaceDataTable](race-datatable)** ✅ - Raças e sub-raças D&D 5e
>

> - **[ClassDataTable](class-datatable)** ✅ - Classes D&D 5e com multiclassing
>
> - **[BackgroundDataTable](background-datatable)** ⏳ - Backgrounds D&D 5e
>
> - **[FeatDataTable](feat-datatable)** ⏳ - Feats D&D 5e
>
> - **[FeatureDataTable](feature-datatable)** ⏳ - Features de classes/raças
>
>___
>
> </details>
---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Suporte (Sistemas) - Sistemas de Suporte</b></summary>

> - **[ProficiencyDataTable](proficiency-datatable)** ⏳ - Proficiências (armas, armaduras, ferramentas)
>

> - **[SkillDataTable](skill-datatable)** ⏳ - Skills D&D 5e
>
> - **[AbilityScoreDataTable](02-TDD/03-dados/data-tables/02-TDD/03-dados/data-tables/abilityscore-datatable)** ⏳ - Ability Scores (STR, DEX, CON, etc.)
>
> - **[TraitDataTable](trait-datatable)** ⏳ - Traits especiais (Darkvision, Fey Ancestry, etc.)
>
> - **[LanguageDataTable](language-datatable)** ⏳ - Idiomas D&D 5e
>
>___
>
> </details>
---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>⚔️ Magia e Combate</b></summary>

> - **[SpellDataTable](spell-datatable)** ⏳ - Spells D&D 5e
>

> - **[SpellSchoolDataTable](02-TDD/03-dados/data-tables/02-TDD/03-dados/data-tables/spellschool-datatable)** ⏳ - Escolas de magia
>
> - **[DamageTypeDataTable](02-TDD/03-dados/data-tables/02-TDD/03-dados/data-tables/damagetype-datatable)** ⏳ - Tipos de dano
>
> - **[ConditionDataTable](condition-datatable)** ⏳ - Condições (Poisoned, Stunned, etc.)
>
> - **[ItemDataTable](item-datatable)** ⏳ - Itens (armas, armaduras, consumíveis)
>
>___
>
> </details>
---

## Status de Documentação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Progresso de Documentação</b></summary>

> | Data Table | Status | Documentação |
> |------------|--------|--------------|
> | RaceDataTable | ✅ Completo | [race-datatable.md](race-datatable) |
> | ClassDataTable | ✅ Completo | [class-datatable.md](class-datatable) |
> | BackgroundDataTable | ⏳ Pendente | - |
> | FeatDataTable | ⏳ Pendente | - |
> | FeatureDataTable | ⏳ Pendente | - |
> | ProficiencyDataTable | ⏳ Pendente | - |
> | SkillDataTable | ⏳ Pendente | - |
> | AbilityScoreDataTable | ⏳ Pendente | - |
> | TraitDataTable | ⏳ Pendente | - |
> | LanguageDataTable | ⏳ Pendente | - |
> | SpellDataTable | ⏳ Pendente | - |
> | SpellSchoolDataTable | ⏳ Pendente | - |
> | DamageTypeDataTable | ⏳ Pendente | - |
> | ConditionDataTable | ⏳ Pendente | - |
> | ItemDataTable | ⏳ Pendente | - |
>

> **Progresso:** 2/15 (13%) ✅
>
>___
>
> </details>
---

## Referências Rápidas

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Estrutura Comum</b></summary>

> Todas as Data Tables seguem padrão comum:
>

> - ✅ Campos de versionamento (`SchemaVersion`, `DataVersion`)
>
> - ✅ Campos obrigatórios (`Name`, `ID`)
>
> - ✅ Gameplay Tags (`TypeTags`)
>
> - ✅ Referências type-safe (`FDataTableRowHandle`)
>
>___
>
> </details>
---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔗 Guias Relacionados</b></summary>

> - **[JSON Schema Validation Guide](json-schema-validation-guide)** - Como validar schemas
>

> - **[Schema Versioning Guide](schema-versioning-guide)** - Versionamento de schemas
>
> - **[Data Architecture](02-TDD/03-dados/data-tables/02-TDD/03-dados/data-architecture)** - Arquitetura de dados do projeto
>
>___
>
> </details>
---

**Última atualização:** 2024-12-27

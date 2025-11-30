# Data Tables - Índice

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> Os Data Tables armazenam dados estruturados de D&D 5e (raças, classes, backgrounds, feats) em formato JSON, permitindo que designers modifiquem regras sem alterar código.
>
> **Filosofia de Estrutura:**
>
> - **Estrutura "Flat" (Plana)**: JSONs relacionais e planos, não profundamente aninhados
> - **Padrão "ID + Tags + Payload"**: Cada entrada tem um ID único, tags para categorização, e payload com dados específicos
> - **Separação Static/Dynamic**: Data Tables contêm apenas definições estáticas (o que o item "é"), não estado dinâmico (o que o item "tem" agora)
> - **Composição sobre Herança**: Use referências por ID ao invés de estruturas aninhadas complexas

>___
</details>

---

## 📖 Documentação

- **[Visão Geral](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/visao-geral)** - Introdução e filosofia de estrutura
- **[Estrutura de Relacionamento](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/estrutura-relacionamento)** - Diagrama de relacionamento entre Data Tables
- **[Estrutura Comum](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/estrutura-comum)** - Padrões e estruturas compartilhadas

### 👤 Personagem

- **[RaceDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/personagem/race-datatable)** - Estrutura de raças
- **[ClassDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/personagem/class-datatable)** - Estrutura de classes
- **[BackgroundDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/personagem/background-datatable)** - Estrutura de backgrounds

### 🛠️ Suporte

- **[FeatDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/feat-datatable)** - Estrutura de feats
- **[FeatureDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/feature-datatable)** - Estrutura de features
- **[ProficiencyDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/proficiency-datatable)** - Estrutura de proficiências
- **[SkillDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/skill-datatable)** - Estrutura de skills
- **[LanguageDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/language-datatable)** - Estrutura de idiomas
- **[AbilityScoreDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/ability-score-datatable)** - Estrutura de atributos
- **[TraitDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/trait-datatable)** - Estrutura de traits
- **[ItemDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/suporte/item-datatable)** - Estrutura de itens

### ⚔️ Combate

- **[SpellDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/combate/spell-datatable)** - Estrutura de magias
- **[SpellSchoolDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/combate/spell-school-datatable)** - Estrutura de escolas de magia
- **[DamageTypeDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/combate/damage-type-datatable)** - Estrutura de tipos de dano
- **[ConditionDataTable](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/combate/condition-datatable)** - Estrutura de condições

### 🔧 Integração e Referência

- **[Integração com Sistema](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/integracao/integracao-sistema)** - Como criar/editar Data Tables no editor e validações aplicadas
- **[Exemplos de JSON](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/exemplos/exemplos-json)** - Exemplos completos de JSON válido
- **[Boas Práticas](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/boas-praticas)** - Recomendações e melhores práticas
- **[Troubleshooting](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/troubleshooting)** - Problemas comuns e soluções

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v2.0 | 2024-12-27 | Índice atualizado após subdivisão de data-tables.md |
| v1.0 | 2024-12-27 | Índice criado após divisão de data-tables.md |

**Navegação:** [← Voltar para Guias](02-TDD/05-guias/data-tables/02-TDD/05-guias/index) | [→ Visão Geral](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/visao-geral)

**Última atualização:** 2024-12-27

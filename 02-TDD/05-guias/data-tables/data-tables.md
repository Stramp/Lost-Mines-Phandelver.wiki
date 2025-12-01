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

- **[Visão Geral](visao-geral)** - Introdução e filosofia de estrutura
- **[Estrutura de Relacionamento](estrutura-relacionamento)** - Diagrama de relacionamento entre Data Tables
- **[Estrutura Comum](estrutura-comum)** - Padrões e estruturas compartilhadas

### 👤 Personagem

- **[RaceDataTable](race-datatable)** - Estrutura de raças
- **[ClassDataTable](class-datatable)** - Estrutura de classes
- **[BackgroundDataTable](background-datatable)** - Estrutura de backgrounds

### 🛠️ Suporte

- **[FeatDataTable](feat-datatable)** - Estrutura de feats
- **[FeatureDataTable](feature-datatable)** - Estrutura de features
- **[ProficiencyDataTable](proficiency-datatable)** - Estrutura de proficiências
- **[SkillDataTable](skill-datatable)** - Estrutura de skills
- **[LanguageDataTable](language-datatable)** - Estrutura de idiomas
- **[AbilityScoreDataTable](ability-score-datatable)** - Estrutura de atributos
- **[TraitDataTable](trait-datatable)** - Estrutura de traits
- **[ItemDataTable](item-datatable)** - Estrutura de itens

### ⚔️ Combate

- **[SpellDataTable](spell-datatable)** - Estrutura de magias
- **[SpellSchoolDataTable](spell-school-datatable)** - Estrutura de escolas de magia
- **[DamageTypeDataTable](damage-type-datatable)** - Estrutura de tipos de dano
- **[ConditionDataTable](condition-datatable)** - Estrutura de condições

### 🔧 Integração e Referência

- **[Integração com Sistema](integracao-sistema)** - Como criar/editar Data Tables no editor e validações aplicadas
- **[Exemplos de JSON](exemplos-json)** - Exemplos completos de JSON válido
- **[Boas Práticas](boas-praticas)** - Recomendações e melhores práticas
- **[Troubleshooting](troubleshooting)** - Problemas comuns e soluções

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v2.0 | 2024-12-27 | Índice atualizado após subdivisão de data-tables.md |
| v1.0 | 2024-12-27 | Índice criado após divisão de data-tables.md |

**Navegação:** [← Voltar para Guias](05-guias) | [→ Visão Geral](visao-geral)

**Última atualização:** 2024-12-27

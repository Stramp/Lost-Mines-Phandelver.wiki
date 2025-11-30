# Estrutura Ideal (Projeto Zerado)

## Arquitetura Baseada em ECS + Data-Oriented Design

**Princípios Fundamentais:**

1. **Data-Oriented Design (DOD)**: Organizar dados por layout de memória, não por hierarquia de classes
2. **Entity Component System (ECS)**: Desacoplar identidade de dados e comportamento
3. **Separação Static/Dynamic**: Definições em Data Tables, estado em componentes runtime
4. **Composição sobre Herança**: Usar composição de componentes ao invés de árvores de herança

**Para mais detalhes sobre DOD e ECS, veja [high-performance-architectures-report.md](../high-performance-architectures-report)**

---

## 📋 Estrutura de Tabelas

### Tabelas de Referência (Master Data) - Prioridade 1

- **[AbilityScoreDataTable](tabelas-referencia/ability-score-datatable)** - 6 atributos
- **[TraitDataTable](tabelas-referencia/trait-datatable)** - Traits reutilizáveis
- **[LanguageDataTable](tabelas-referencia/language-datatable)** - Idiomas
- **[SkillDataTable](tabelas-referencia/skill-datatable)** - 18 skills
- **[SpellDataTable](tabelas-referencia/spell-datatable)** - Todas as magias D&D 5e
- **[SpellSchoolDataTable](tabelas-referencia/spell-school-datatable)** - 8 escolas
- **[DamageTypeDataTable](tabelas-referencia/damage-type-datatable)** - 10 tipos de dano
- **[ConditionDataTable](tabelas-referencia/condition-datatable)** - 14 condições

### Tabelas Principais - Prioridade 2

- **[RaceDataTable](tabelas-principais/race-datatable)** - Raças e sub-raças
- **[ClassDataTable](tabelas-principais/class-datatable)** - Classes e progressão
- **[BackgroundDataTable](tabelas-principais/background-datatable)** - Backgrounds
- **[FeatDataTable](tabelas-principais/feat-datatable)** - Feats
- **[FeatureDataTable](tabelas-principais/feature-datatable)** - Features
- **[ProficiencyDataTable](tabelas-principais/proficiency-datatable)** - Proficiências
- **[ItemDataTable](tabelas-principais/item-datatable)** - Itens

---

## 🔗 Navegação

- [📚 Relatório - Índice](./index)
- [📊 Tabelas de Referência](tabelas-referencia/index)
- [📊 Tabelas Principais](tabelas-principais/index)

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Documentação inicial extraída de ideal-data-structure-report.md |

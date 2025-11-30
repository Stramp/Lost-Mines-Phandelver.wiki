# Estrutura Ideal (Projeto Zerado)

## Arquitetura Baseada em ECS + Data-Oriented Design

**Princípios Fundamentais:**

1. **Data-Oriented Design (DOD)**: Organizar dados por layout de memória, não por hierarquia de classes
2. **Entity Component System (ECS)**: Desacoplar identidade de dados e comportamento
3. **Separação Static/Dynamic**: Definições em Data Tables, estado em componentes runtime
4. **Composição sobre Herança**: Usar composição de componentes ao invés de árvores de herança

**Para mais detalhes sobre DOD e ECS, veja [high-performance-architectures-report.md](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/high-performance-architectures-report)**

---

## 📋 Estrutura de Tabelas

### Tabelas de Referência (Master Data) - Prioridade 1

- **[AbilityScoreDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/ability-score-datatable)** - 6 atributos
- **[TraitDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/trait-datatable)** - Traits reutilizáveis
- **[LanguageDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/language-datatable)** - Idiomas
- **[SkillDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/skill-datatable)** - 18 skills
- **[SpellDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/spell-datatable)** - Todas as magias D&D 5e
- **[SpellSchoolDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/spell-school-datatable)** - 8 escolas
- **[DamageTypeDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/damage-type-datatable)** - 10 tipos de dano
- **[ConditionDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/condition-datatable)** - 14 condições

### Tabelas Principais - Prioridade 2

- **[RaceDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/race-datatable)** - Raças e sub-raças
- **[ClassDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/class-datatable)** - Classes e progressão
- **[BackgroundDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/background-datatable)** - Backgrounds
- **[FeatDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/feat-datatable)** - Feats
- **[FeatureDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/feature-datatable)** - Features
- **[ProficiencyDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/proficiency-datatable)** - Proficiências
- **[ItemDataTable](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/item-datatable)** - Itens

---

## 🔗 Navegação

- [📚 Relatório - Índice](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/index)
- [📊 Tabelas de Referência](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-referencia/index)
- [📊 Tabelas Principais](02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure/tabelas-principais/index)

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Documentação inicial extraída de ideal-data-structure-report.md |

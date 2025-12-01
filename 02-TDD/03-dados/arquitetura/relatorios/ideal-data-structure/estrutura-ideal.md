# Estrutura Ideal (Projeto Zerado)

## Arquitetura Baseada em ECS + Data-Oriented Design

**Princípios Fundamentais:**

1. **Data-Oriented Design (DOD)**: Organizar dados por layout de memória, não por hierarquia de classes
2. **Entity Component System (ECS)**: Desacoplar identidade de dados e comportamento
3. **Separação Static/Dynamic**: Definições em Data Tables, estado em componentes runtime
4. **Composição sobre Herança**: Usar composição de componentes ao invés de árvores de herança

**Para mais detalhes sobre DOD e ECS, veja [high-performance-architectures-report.md](high-performance-architectures-report)**

---

## 📋 Estrutura de Tabelas

### Tabelas de Referência (Master Data) - Prioridade 1

- **[AbilityScoreDataTable](ability-score-datatable)** - 6 atributos
- **[TraitDataTable](trait-datatable)** - Traits reutilizáveis
- **[LanguageDataTable](language-datatable)** - Idiomas
- **[SkillDataTable](skill-datatable)** - 18 skills
- **[SpellDataTable](spell-datatable)** - Todas as magias D&D 5e
- **[SpellSchoolDataTable](spell-school-datatable)** - 8 escolas
- **[DamageTypeDataTable](damage-type-datatable)** - 10 tipos de dano
- **[ConditionDataTable](condition-datatable)** - 14 condições

### Tabelas Principais - Prioridade 2

- **[RaceDataTable](race-datatable)** - Raças e sub-raças
- **[ClassDataTable](class-datatable)** - Classes e progressão
- **[BackgroundDataTable](background-datatable)** - Backgrounds
- **[FeatDataTable](feat-datatable)** - Feats
- **[FeatureDataTable](feature-datatable)** - Features
- **[ProficiencyDataTable](proficiency-datatable)** - Proficiências
- **[ItemDataTable](item-datatable)** - Itens

---

## 🔗 Navegação

- [📚 Relatório - Índice](ideal-data-structure)
- [📊 Tabelas de Referência](tabelas-referencia)
- [📊 Tabelas Principais](tabelas-principais)

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Documentação inicial extraída de ideal-data-structure-report.md |

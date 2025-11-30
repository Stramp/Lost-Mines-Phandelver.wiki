# Data Tables - Visão Geral

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Extraído de data-tables.md |

---

## 📊 Visão Geral

Os Data Tables armazenam dados estruturados de D&D 5e (raças, classes, backgrounds, feats) em formato JSON, permitindo que designers modifiquem regras sem alterar código.

**Filosofia de Estrutura:**

- **Estrutura "Flat" (Plana)**: JSONs relacionais e planos, não profundamente aninhados (o importador do Unreal quebra com estruturas muito aninhadas)
- **Padrão "ID + Tags + Payload"**: Cada entrada tem um ID único, tags para categorização, e payload com dados específicos
- **Separação Static/Dynamic**: Data Tables contêm apenas definições estáticas (o que o item "é"), não estado dinâmico (o que o item "tem" agora)
- **Composição sobre Herança**: Use referências por ID ao invés de estruturas aninhadas complexas

**📖 Para mais detalhes sobre arquitetura de dados, veja:**

- [Estrutura de Dados Ideal](02-TDD/05-guias/data-tables/02-TDD/Estudos/ideal-data-structure-report)
- [Arquiteturas de Alta Performance](02-TDD/05-guias/data-tables/02-TDD/Estudos/high-performance-architectures-report)

---

## 🔗 Estrutura de Relacionamento

```mermaid
erDiagram
RaceDataTable ||--o{ Subrace : contains
ClassDataTable ||--o{ Subclass : contains
CharacterSheetDataAsset }o--|| RaceDataTable : uses
CharacterSheetDataAsset }o--|| ClassDataTable : uses
CharacterSheetDataAsset }o--|| BackgroundDataTable : uses
CharacterSheetDataAsset }o--|| FeatDataTable : uses
```

---

**Navegação:** [← Índice](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/index) | [→ Estrutura Comum](02-TDD/05-guias/data-tables/02-TDD/05-guias/data-tables/estrutura-comum)

**Última atualização:** 2024-12-27

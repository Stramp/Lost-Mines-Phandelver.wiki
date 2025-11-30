# Arquitetura de Dados

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v2.0 | 2024-12-27 | Limpeza: removido frontmatter, padronizado formato |
| v1.0 | 2024-12-27 | Versão inicial |

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📚 Visão Geral</b></summary>

> Esta seção contém documentação sobre **arquitetura de dados, organização de tabelas, banco de dados e estruturas de dados** para projetos de alta complexidade e escala.
>

> Explore os documentos abaixo para entender como os dados são organizados, normalizados e otimizados no projeto MyProject2.
>
> **📖 Documentação Relacionada:**
>
> - **[Regras D&D 5e](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/03 - TDD/dnd-rules/index)** - Regras implementadas no sistema
>
> - **[GAS + D&D Adaptation](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/design/gas-dnd-adaptation)** - Como D&D 5e é adaptado para GAS
>
> - **[Arquitetura Técnica](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/architecture)** - Arquitetura completa do projeto
>
>___</details>
---

## Documentos Principais


<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔬 Relatórios de Pesquisa</b></summary>

> **[high-performance-architectures-report.md](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/high-performance-architectures-report)** - Relatório completo sobre arquiteturas de alta performance:
>
> - Data-Oriented Design (DOD) vs OOP
>
> - Entity Component Systems (ECS)
>
> - Arquitetura de dados em Baldur's Gate 3 (Larian Studios)
>
> - Persistência e serialização de estado complexo
>
> - Arquiteturas de dados em escala planetária (Facebook TAO, Twitter/X)
>
> - Engenharia de banco de dados para atributos dinâmicos
>
> - Infraestrutura física e otimização de hardware
>
> - Governança, analytics e evolução de schema
>
> [Ver relatório completo](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/high-performance-architectures-report)
>

>___
</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Estrutura de Dados Ideal</b></summary>

> **[ideal-data-structure-report.md](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/ideal-data-structure-report)** - Relatório completo sobre estrutura de dados ideal:
>
> - Análise completa dos JSONs existentes
>
> - Problemas críticos identificados
>
> - Estrutura ideal baseada em ECS + Data-Oriented Design
>
> - Tabelas de referência (Master Data)
>
> - Tabelas principais com IDs únicos
>
> - Padrão de nomenclatura de IDs
>
> - Checklist de migração completo
>
> - Comparação antes vs depois
>
> - Benefícios e prioridades de implementação
>
> [Ver relatório completo](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/ideal-data-structure-report)
>

>___
</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🗄️ Arquitetura de Banco de Dados</b></summary>

> **[database-architecture.md](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/database-architecture)** - Documentação completa da arquitetura de banco de dados implementada:
>
> - Padrão "ID + Tags + Payload"
>
> - FDataTableRowHandle: Referências type-safe
>
> - Gameplay Tags: Categorização flexível
>
> - Soft References: Lazy loading
>
> - Estrutura de Data Tables (Master Data e Principais)
>
> - Scripts de migração
>
> - Helpers e utilitários
>
> - Checklist de implementação
>
> [Ver arquitetura completa](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/database-architecture)
>

>___
</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>⚡ Carregamento Centralizado (Data Registry)</b></summary>

> **[data-registry-architecture.md](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/data-registry-architecture)** - Arquitetura de alto desempenho para carregamento centralizado:
>
> - UDataRegistrySubsystem: Solução nativa da Epic Games
>
> - Carregamento único na inicialização (Preload/CacheAll)
>
> - Acesso O(1) via Hash Maps (FindRow)
>
> - Dados estáticos vs dinâmicos (Padrão Flyweight)
>
> - Thread safety e imutabilidade
>
> - Gerenciamento de memória (Hard vs Soft References)
>
> - Integração futura com MassEntity (ECS)
>
> - Comparativo: Lyra vs Data Registry
>
> - Guia completo de implementação C++
>
> [Ver arquitetura completa](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/data-registry-architecture)
>

>___
</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔍 Revisão Estrutural</b></summary>

> **[structural-review-report.md](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/reviews/structural-review-report)** - Relatório completo de revisão estrutural:
>
> - Análise da estrutura atual (JSON, Data Tables, Documentação)
>
> - Problemas identificados (críticos, médios, baixos)
>
> - Sugestões de melhorias baseadas em referências AAA
>
> - Referências e justificativas (JSON Best Practices, DOD, ECS, BG3)
>
> - Plano de implementação priorizado (3 fases)
>
> - Comparação com padrões da indústria
>
> [Ver revisão estrutural](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/reviews/structural-review-report)
>

>___
</details>
---

## Navegação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔗 Links Úteis</b></summary>

> **Documentação Principal:**
>

> - [Relatório de Arquiteturas de Alta Performance](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/high-performance-architectures-report) - Pesquisa completa sobre sistemas de dados complexos
>
> - [Estrutura de Dados Ideal](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/ideal-data-structure-report) - Análise e recomendações para o projeto
>
> - [Revisão Estrutural Completa](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/reviews/structural-review-report) - Análise e melhorias sugeridas
>
> - [Arquitetura de Banco de Dados](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/database-architecture) - Padrão "ID + Tags + Payload"
>
> - [Carregamento Centralizado (Data Registry)](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/data-registry-architecture) - Arquitetura de alto desempenho
>
> - [JSON Schema](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/implementacao/json-schema) - Validação e versionamento
>
> **Outras Seções:**
>
> - [Arquitetura Técnica](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/architecture) - Arquitetura completa do projeto
>
> - [API Reference](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/api) - Referência de classes
>
> - [Guias Práticos](02-TDD/03-dados/arquitetura/implementacao/02-TDD/03-dados/arquitetura/guides/) - Guias passo a passo
>
>___</details>
---

**Última atualização:** 2024-12-27

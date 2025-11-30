# Arquitetura do Projeto - MyProject2

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v3.0 | 2024-12-27 | Refatorado: convertido em overview, removido conteúdo duplicado e GDD |
| v2.0 | 2024-12-27 | Refatoração: removido frontmatter, atualizado para estrutura numerada |
| v1.0 | 2024-12-27 | Versão inicial |

---

## Visão Geral

Este documento fornece uma **visão geral** da arquitetura técnica do projeto, baseada em princípios de design que garantem código limpo, manutenível, escalável e preparado para multiplayer.

**📖 Para documentação detalhada, consulte as seções específicas abaixo.**

---

## 📋 Navegação da Documentação de Arquitetura

### 1. [Princípios de Design](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/index)

Os 5 princípios fundamentais que guiam a arquitetura:

- **[Data-Driven](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/data-driven)** - Implementação técnica de Data-Driven
- **[Modularidade](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/modularidade)** - Implementação técnica de Modularidade
- **[Editor-Friendly](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/editor-friendly)** - Implementação técnica de Editor-Friendly
- **[Multiplayer-Ready](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/multiplayer-ready)** - Implementação técnica de Multiplayer
- **[Separation of Concerns](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/principios/separation-of-concerns)** - Implementação técnica de Separação de Responsabilidades

### 2. [Arquitetura em Camadas](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/camadas/index)

Arquitetura em 4 camadas distintas:

- **[Camada 1: Data Assets](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/camadas/layer-1-data-assets)** - Editor/Configuração
- **[Camada 2: Bridge Components](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/camadas/layer-2-bridge-components)** - Aplicação de Regras
- **[Camada 3: Runtime Data Components](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/camadas/layer-3-runtime-data)** - Dados Replicáveis
- **[Camada 4: Feature Components](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/camadas/layer-4-feature-components)** - Lógica Específica

### 3. [Fluxo de Dados](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/fluxo-dados)

Diagrama de fluxo de dados entre Editor, Servidor e Cliente.

### 4. [Arquitetura CreateSheet/](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/createsheet)

Motores desacoplados para criação de personagem:

- **FCharacterSheetCore** - Orquestrador
- **FRaceBonusMotor** - Motor de Bônus Raciais
- **FPointBuyMotor** - Motor de Point Buy
- **FMulticlassMotor** - Motor de Multiclassing
- **FCharacterSheetData** - Estrutura Genérica

**📖 Para mais detalhes, veja [Arquitetura CreateSheet/](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/createsheet)**

### 5. Data-Oriented Design e ECS

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Princípios de Performance e Arquitetura</b></summary>

> O projeto segue princípios de **Data-Oriented Design (DOD)** e está preparado para evoluir para um padrão **Entity Component System (ECS)** quando necessário.
>
> **Filosofia Técnica:**
>
> - **Composição sobre Herança**: Use composição de componentes ao invés de árvores de herança complexas
> - **Separação Static/Dynamic**: Definições em Data Tables (o que o item "é"), estado em componentes runtime (o que o item "tem" agora)
> - **Padrão "ID + Tags + Payload"**: Identificador único + metadados + dados específicos
> - **Estrutura "Flat"**: JSONs planos e relacionais, não profundamente aninhados
>
> **Aplicação Técnica no Projeto:**
>
> - Data Tables contêm apenas definições estáticas (raça, classe, traits)
> - Componentes runtime contêm estado dinâmico (HP atual, buffs ativos, escolhas do jogador)
> - Referências por ID, nunca por string/Name
> - Estruturas JSON planas e relacionais
>
> **📖 Para detalhes completos sobre DOD, ECS e arquiteturas de alta performance, veja:**
>
> - [Relatório de Arquiteturas de Alta Performance](02-TDD/01-arquitetura/principios/02-TDD/03-dados/arquitetura/relatorios/high-performance-architectures-report)
> - [Relatório de Estrutura de Dados Ideal](02-TDD/01-arquitetura/principios/02-TDD/03-dados/arquitetura/relatorios/ideal-data-structure-report)
> - [Arquitetura de Carregamento Centralizado (Data Registry)](02-TDD/01-arquitetura/principios/02-TDD/03-dados/arquitetura/implementacao/data-registry-architecture) - Carregamento único e acesso O(1)

>___
</details>

### 6. [Preparação para GAS](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/index)

Arquitetura GAS - Preparação e Padrões:

- **[Visão Geral](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/index)** - Overview da preparação
- **[Localização do ASC](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/asc-location)** - Onde criar o ASC
- **[AttributeSet](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/attribute-set)** - Atributos em C++
- **[Gameplay Abilities](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/gameplay-abilities)** - Habilidades em Blueprint
- **[UI Reativa](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/ui-reativa)** - Event-Driven UI
- **[Gerenciamento de Habilidades](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/gerenciamento-habilidades)** - Handles
- **[Data Assets Concedendo Habilidades](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/data-assets-habilidades)** - Data-Driven
- **[Replication Modes](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/multiplayer)** - Multiplayer
- **[Migração do Projeto](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/migracao-projeto)** - Plano de migração
- **[Checklist de Implementação](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/checklist-implementacao)** - Checklist

### 7. [Regras de Implementação](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/regras-implementacao)

Guia de regras e padrões técnicos para implementação.

### 8. [Checklist de Arquitetura](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/checklist)

Checklist antes de criar novo código.

### 9. [Estrutura de Arquivos Recomendada](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/estrutura-arquivos)

Organização de diretórios e arquivos, incluindo organização modular do CharacterSheetDataAsset.

### 10. [Sistema de Logging](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/logging)

Sistema centralizado de logging com suporte a popups no editor e throttle.

### 11. [Referências](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/referencias)

Documentação do projeto e links externos.

---

## 📚 Referências de Design (GDD)

Para entender **O QUÊ** e **PORQUÊ** (design), consulte:

- **[Pilares de Design](02-TDD/01-arquitetura/principios/01 - GDD/01-visao-geral/pilares-design)** - Porquê usar Data-Driven, Modularidade, etc.
- **[Sistemas de Personagem](02-TDD/01-arquitetura/principios/01 - GDD/02-mecanicas/sistemas-personagem)** - Design de sistemas de personagem
- **[Estrutura do Projeto](02-TDD/01-arquitetura/principios/01 - GDD/01-visao-geral/estrutura-projeto)** - Visão geral do projeto

**💡 Lembre-se:** Este documento (TDD) explica **COMO** implementar tecnicamente. O GDD explica **O QUÊ** e **PORQUÊ**.

---

**Navegação:** [← Voltar para Arquitetura](02-TDD/01-arquitetura/principios/02-TDD/01-arquitetura/index)

**Última atualização:** 2024-12-27

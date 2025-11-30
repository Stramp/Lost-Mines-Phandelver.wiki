# 1. Arquitetura Técnica

**Versão:** 1.0  
**Data:** 2024-12-27  
**Última Atualização:** 2024-12-27  
**Owner:** Desenvolvedor Solo  
**Próxima Revisão:** 2025-01-15

**Histórico de Mudanças:**
- v1.0 (2024-12-27): Versão inicial da documentação de arquitetura

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🏗️ Arquitetura</b></summary>

> Esta seção contém a documentação completa da arquitetura técnica do projeto: princípios, sistemas e camadas.

>___
</details>

---

## 📋 Índice da Documentação de Arquitetura

### 1. [Princípios de Design](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios)

Os 5 princípios fundamentais que guiam a arquitetura:

- **[Data-Driven](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios/data-driven)** - Todas as regras vêm de Data Tables/Assets
- **[Modularidade](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios/modularidade)** - Código organizado por domínio
- **[Editor-Friendly](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios/editor-friendly)** - Sistema funciona no editor
- **[Multiplayer-Ready](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios/multiplayer-ready)** - Preparado para multiplayer
- **[Separation of Concerns](02-TDD/01-arquitetura/02-TDD/01-arquitetura/principios/separation-of-concerns)** - Separação de responsabilidades

### 2. [Arquitetura em Camadas](02-TDD/01-arquitetura/02-TDD/01-arquitetura/camadas)

Arquitetura em 4 camadas distintas:

- **[Camada 1: Data Assets](02-TDD/01-arquitetura/02-TDD/01-arquitetura/camadas/layer-1-data-assets)** - Editor/Configuração
- **[Camada 2: Bridge Components](02-TDD/01-arquitetura/02-TDD/01-arquitetura/camadas/layer-2-bridge-components)** - Aplicação de Regras
- **[Camada 3: Runtime Data Components](02-TDD/01-arquitetura/02-TDD/01-arquitetura/camadas/layer-3-runtime-data)** - Dados Replicáveis
- **[Camada 4: Feature Components](02-TDD/01-arquitetura/02-TDD/01-arquitetura/camadas/layer-4-feature-components)** - Lógica Específica

### 3. [Fluxo de Dados](02-TDD/01-arquitetura/02-TDD/01-arquitetura/fluxo-dados)

Diagrama de fluxo de dados entre Editor, Servidor e Cliente.

### 4. [Arquitetura CreateSheet/](02-TDD/01-arquitetura/02-TDD/01-arquitetura/createsheet)

Motores desacoplados para criação de personagem.

### 5. [Data-Oriented Design e ECS](02-TDD/01-arquitetura/02-TDD/01-arquitetura/data-oriented-design)

Princípios de performance e arquitetura.

### 6. [Preparação para GAS](02-TDD/01-arquitetura/02-TDD/01-arquitetura/gas-preparation)

Arquitetura GAS - Preparação e Padrões.

### 7. [Regras de Implementação](02-TDD/01-arquitetura/02-TDD/01-arquitetura/regras-implementacao)

Guia de regras e padrões.

### 8. [Checklist de Arquitetura](02-TDD/01-arquitetura/02-TDD/01-arquitetura/checklist)

Checklist antes de criar novo código.

### 9. [Estrutura de Arquivos Recomendada](02-TDD/01-arquitetura/02-TDD/01-arquitetura/estrutura-arquivos)

Organização de diretórios e arquivos.

### 10. [Sistema de Logging](02-TDD/01-arquitetura/02-TDD/01-arquitetura/logging)

Sistema centralizado de logging.

### 11. [Referências](02-TDD/01-arquitetura/02-TDD/01-arquitetura/referencias)

Documentação do projeto e links externos.

### 12. [Sistemas](02-TDD/01-arquitetura/02-TDD/01-arquitetura/sistemas)

- **[Adaptação D&D 5e para GAS](02-TDD/01-arquitetura/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation)** - Adaptação completa de regras D&D 5e para Gameplay Ability System

---

**Navegação Principal:** [← Voltar ao Dashboard](02-TDD/01-arquitetura/02-TDD/01-arquitetura/dashboard-template) | [→ Próxima Seção: API](02-TDD/01-arquitetura/02-TDD/02-api)

---

**Última atualização:** 2024-12-27

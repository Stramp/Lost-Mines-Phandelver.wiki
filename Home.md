---
title: "Home"
---

# Documentação do Projeto MyProject2

**Versão:** 1.0  
**Data:** 2024-12-27  
**Última Atualização:** 2024-12-27  
**Owner:** Desenvolvedor Solo  
**Próxima Revisão:** 2025-01-15

**Histórico de Mudanças:**
- v1.0 (2024-12-27): Versão inicial da página Home consolidada

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📚 Bem-vindo</b></summary>

> **Bem-vindo à documentação completa do projeto!**
>
> Este é um sistema de criação de fichas de personagem D&D 5e para Unreal Engine 5.7, baseado na campanha **Lost Mine of Phandelver**.
>
> Explore as seções abaixo para entender a arquitetura, regras, guias práticos e planejamento do projeto.

>___
</details>

---

## 🚀 Início Rápido

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>👨‍💻 Para Desenvolvedores</b></summary>

> Links rápidos para desenvolvedores:
>
> 1. **[TDD - Índice](02-TDD)** - Documentação técnica completa
> 2. **[Arquitetura Técnica](02-TDD/01-arquitetura)** - Entenda a estrutura do projeto
> 3. **[Guia de Setup](02-TDD/05-guias/setup)** - Configure o ambiente de desenvolvimento
> 4. **[API Reference](02-TDD/02-api)** - Referência completa de classes e funções

>___
</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎨 Para Designers</b></summary>

> Links rápidos para designers:
>
> 1. **[GDD - Índice](01-GDD)** - Documentação de design completa
> 2. **[Game Design Document](01-GDD/01-visao-identidade)** - Visão completa do jogo
> 3. **[Mecânicas](01-GDD/02-mecanicas)** - Sistemas de gameplay
> 4. **[Narrativa](01-GDD/04-narrativa)** - História e mundo do jogo

>___
</details>

---

## 📚 Estrutura da Documentação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎮 Game Design Document (GDD)</b></summary>

> Documentação de design focada em **"o quê"** e **"por quê"**:
>
> - **[GDD - Índice Completo](01-GDD)** - Acesse todas as seções do GDD
> - **Visão e Identidade** - Conceito, gênero, público-alvo
> - **Mecânicas** - Combate, personagem, inventário, magias
> - **IA e Comportamento** - Bestiário, FSM, comportamentos
> - **Narrativa** - História, personagens, ramificações
> - **Economia** - Fontes/drenos, loot, monetização
> - **Level Design** - Layouts, mapas, ritmo
> - **UI/UX** - Wireframes, fluxo de navegação
> - **Áudio** - Música, efeitos sonoros
> - **Banco de Dados** - Mecânicas, assets, lore
>
> **Documentos Principais:**
>
> - [**Dashboard GDD**](01-GDD/dashboard-template) - Dashboard com visão geral e navegação completa do GDD
> - [**Regras D&D 5e**](02-TDD/04-regras-dnd) - Documentação algorítmica das regras
>
> **Regras D&D 5e Implementadas:**
>
> | Regra | Status | Documento |
> |-------|--------|-----------|
> | Ability Scores | ✅ | [ability-scores](02-TDD/04-regras-dnd/sistemas/ability-scores) |
> | Point Buy | ✅ | [point-buy](02-TDD/04-regras-dnd/criacao/point-buy) |
> | Raças | ✅ | [races](02-TDD/04-regras-dnd/criacao/races) |
> | Multiclassing | ✅ | [multiclassing](02-TDD/04-regras-dnd/criacao/multiclassing) |
> | Spellcasting | 🔮 | [spellcasting](02-TDD/04-regras-dnd/sistemas/spellcasting) |

>___
</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Technical Design Document (TDD)</b></summary>

> Documentação técnica focada em **"como"** implementar:
>
> - **[TDD - Índice Completo](02-TDD)** - Acesse todas as seções do TDD
> - **Arquitetura** - Princípios, camadas, sistemas
> - **API** - Componentes, helpers, motores
> - **Dados** - Data Tables, estruturas, arquitetura
> - **Regras D&D** - Algoritmos e implementação
> - **Guias** - Setup, workflows, testes, troubleshooting
> - **Pseudocódigo** - Lógica de sistemas críticos
>
> **Categorias Principais:**
>
> | Categoria | Documentos |
> |-----------|------------|
> | **Arquitetura** | [Arquitetura](02-TDD/01-arquitetura) - Arquitetura completa |
> | **API** | [API Reference](02-TDD/02-api) - Referência de API |
> | **Data Architecture** | [Arquitetura de Dados](02-TDD/03-dados/arquitetura) - Organização de dados |
> | **Guides** | [Guias](02-TDD/05-guias) - Guias práticos |
>
> **Guias Disponíveis:**
>
> - [Setup](02-TDD/05-guias/setup) - Configurar ambiente
> - [Getting Started](02-TDD/05-guias/setup/getting-started) - Criar primeiro personagem
> - [Workflows](02-TDD/05-guias/uso/workflows) - Fluxos principais
> - [Testes](02-TDD/05-guias/testes) - Testes automatizados

>___
</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Planejamento</b></summary>

> Documentação de planejamento e roadmap:
>
> - **[Planning - Índice Completo](04-Planning)** - Acesse roadmap e metodologia
> - **[Roadmap](04-Planning/roadmap/Roadmap)** - Fases e itens de desenvolvimento
> - **[Metodologia](04-Planning/metodologia/personal-kanban-espiral)** - Personal Kanban + Desenvolvimento em Espiral
> - **[Ciclos de Execução](04-Planning/ciclos)** - 154 ciclos detalhados de desenvolvimento
>
> **Fases do Roadmap:**
>
> | Fase | Status | Descrição |
> |------|--------|-----------|
> | **Fase 1** | ✅ | Sistema de Fichas Básico |
> | **Fase 1.5** | 🔄 | Melhorias e Completude D&D 5e |
> | **Fase 2** | 🔮 | Sistema de Itens e Inventário |
> | **Fase 3** | 🔮 | Sistema de Combate |
> | **Fase 4** | 🔮 | Sistema de Magias |
> | **Fase 5** | 🔮 | Migração para GAS |

>___
</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📚 Referências</b></summary>

> Documentação de referência e recursos:
>
> - **[Referências Técnicas](Referencias-Tecnicas)** - Compêndios, guias, estudos
> - **[Navegação](NAVIGATION)** - Mapa completo da documentação
> - **[Glossário](GLOSSARY)** - Termos e conceitos

>___
</details>

---

## 🎯 Navegação Rápida

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔍 Por Tarefa</b></summary>

> Navegação rápida por tipo de tarefa:
>
> - **Quero começar do zero** → [Setup](02-TDD/05-guias/setup)
> - **Quero criar um personagem** → [Criação de Personagem](02-TDD/04-regras-dnd/criacao)
> - **Quero entender a arquitetura** → [Arquitetura](02-TDD/01-arquitetura)
> - **Quero implementar uma feature** → [Planning](04-Planning) → [Roadmap](04-Planning/roadmap/Roadmap)
> - **Tenho um problema** → [Troubleshooting](02-TDD/05-guias/data-tables/troubleshooting)
> - **Quero escrever testes** → [Guia de Testes](02-TDD/05-guias/testes)

>___
</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Por Conceito</b></summary>

> Navegação rápida por conceito técnico:
>
> - **Data-Driven Design** → [Arquitetura](02-TDD/01-arquitetura/principios/data-driven)
> - **Component-Based Architecture** → [Arquitetura](02-TDD/01-arquitetura/principios/separation-of-concerns)
> - **Point Buy System** → [Regras D&D](02-TDD/04-regras-dnd/criacao/point-buy)
> - **Multiclassing** → [Regras D&D](02-TDD/04-regras-dnd/criacao/multiclassing)
> - **Gameplay Ability System (GAS)** → [Preparação GAS](02-TDD/01-arquitetura/gas-preparation)

>___
</details>

---

## 📖 Documentos Principais

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Links Essenciais</b></summary>

> Documentos principais da documentação:
>
> - **[Navegação Completa](NAVIGATION)** - Mapa detalhado de toda documentação
> - **[Glossário](GLOSSARY)** - Termos e conceitos explicados
> - **[Planning](04-Planning)** - Planejamento completo
> - **[Roadmap](04-Planning/roadmap/Roadmap)** - Planejamento de desenvolvimento
> - **[Metodologia](04-Planning/metodologia/personal-kanban-espiral)** - Como trabalhamos
> - **[Ciclos de Execução](04-Planning/ciclos)** - 154 ciclos detalhados

>___
</details>

---

## 📊 Status do Projeto

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>✅ Progresso Atual</b></summary>

> | Área | Status | Progresso |
> |------|--------|-----------|
> | **Arquitetura** | ✅ Completo | 100% |
> | **Sistema de Fichas** | ✅ Completo | 100% |
> | **Point Buy** | ✅ Completo | 100% |
> | **Multiclassing** | ✅ Completo | 100% |
> | **Testes** | 🔄 Em Progresso | 60% |
> | **Documentação** | ✅ Completo | 100% |
>
> **Ciclos de Execução (Fase 1):**
>
> - **Total:** 40 ciclos
> - **Completos:** ~12 (30%)
> - **Em Progresso:** 1 (2.5%)
> - **Pendentes:** ~27 (67.5%)

>___
</details>

---

## 💡 Primeiros Passos

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🚀 Começando</b></summary>

> **Novo no projeto?** Siga estes passos:
>
> 1. [Leia o README](README) - Entenda o projeto
> 2. [Configure o ambiente](02-TDD/05-guias/setup) - Instale e configure
> 3. [Crie Data Tables](02-TDD/05-guias/data-tables/data-tables-setup) - Configure dados
> 4. [Crie seu primeiro personagem](02-TDD/05-guias/setup/getting-started) - Primeiro uso
>
> **Quer entender a arquitetura?**
>
> 1. [Veja o resumo](ARCHITECTURE) - Visão geral
> 2. [Leia a arquitetura completa](02-TDD/01-arquitetura) - Detalhes
> 3. [Consulte a API](02-TDD/02-api) - Classes e funções

>___
</details>

---

## 📖 Organização da Documentação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🗺️ Estrutura Hierárquica</b></summary>

> Esta documentação segue uma estrutura hierárquica tipo **iceberg**, com explicações resumidas na superfície que linkam para documentos mais profundos e detalhados.
>
> **Níveis de Profundidade:**
>
> - **Nível 1 (Superfície):** Visão geral e resumos - `Home.md`, `NAVIGATION.md` e `ARCHITECTURE.md` na raiz
> - **Nível 2 (Intermediário):** Documentos organizados por categoria - `01-GDD/`, `02-TDD/`, `04-Planning/`
> - **Nível 3 (Profundo):** Documentos específicos e detalhados - arquivos individuais dentro de cada categoria
> - **Nível 4+ (Muito Profundo):** Seções específicas dentro de documentos, exemplos de código, referências técnicas
>
> **Separação de Responsabilidades:**
>
> - **GDD (Design):** Regras de jogo, mecânicas D&D 5e, visão do produto final
> - **TDD (Técnico):** Arquitetura, API, implementação, guias de desenvolvimento
> - **Planning:** Roadmap completo, fases de desenvolvimento, decisões arquiteturais

>___
</details>

---

## 🔍 Busca Rápida

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔎 Ferramentas de Busca</b></summary>

> Use a barra lateral para navegar ou consulte:
>
> - **[Navegação](NAVIGATION)** - Mapa completo
> - **[Glossário](GLOSSARY)** - Busca por termos
> - **[Home](Home)** - Este documento (página inicial)

>___
</details>

---

**Última atualização:** 2024-12-27

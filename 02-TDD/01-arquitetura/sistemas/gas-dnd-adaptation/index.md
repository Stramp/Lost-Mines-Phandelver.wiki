# Adaptação D&D 5e para GAS - Índice

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Índice criado após divisão de gas-dnd-adaptation.md |

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Documento de Design:** Explica como adaptar as regras de D&D 5e para um jogo Action RPG no Unreal Engine 5 usando Gameplay Ability System (GAS).
>
> **⚠️ Status do Projeto:**
>
> **✅ Implementado Atualmente:**
> - Sistema de fichas completo: `UCharacterSheetDataAsset`, `UCharacterSheetComponent`, `UCharacterDataComponent`
> - Replicação multiplayer: `DOREPLIFETIME` em `UCharacterDataComponent` (13 propriedades replicáveis)
> - Motores desacoplados: `FMulticlassMotor`, `FPointBuyMotor`, `FRaceBonusMotor`, `FCharacterSheetCore`
> - Arquitetura em 4 camadas: Data Assets → Bridge Components → Runtime Data Components → Feature Components
>
> **🔮 Planejado (Futuro):**
> - Migração para GAS (Gameplay Ability System) - este documento explica como será implementado
> - Feature Components (Fase 5): `USpellcastingComponent`, `USecondWindComponent`, `UActionSurgeComponent`

>___
</details>

---

## 📖 Documentação

- **[Visão Geral](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/visao-geral)** - RPG de Mesa vs Jogo Digital
- **[Conceitos Fundamentais](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/conceitos-fundamentais)** - Os 3 Pilares do GAS
- **[Fluxos Práticos](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/fluxos-praticos)** - Exemplos do RPG de Mesa para o Jogo
- **[Adaptação de Regras](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/adaptacao-regras)** - Como adaptar regras D&D 5e
- **[Action RPG Combate](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/action-rpg-combate)** - Colisão Real e Combate
- **[Condições e Efeitos](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/condicoes-efeitos)** - Sistema de Condições D&D 5e
- **[Magias e Habilidades](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/magias-habilidades)** - Spellcasting e Habilidades de Classe
- **[Multiplayer](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/multiplayer)** - Sincronização e Autoridade

---

**Navegação:** [← Voltar para Sistemas](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/index) | [→ Visão Geral](02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/02-TDD/01-arquitetura/sistemas/gas-dnd-adaptation/visao-geral)

**Última atualização:** 2024-12-27

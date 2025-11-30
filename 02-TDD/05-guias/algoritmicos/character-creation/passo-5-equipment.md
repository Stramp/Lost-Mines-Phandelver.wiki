# Passo 5: Equipment - Guia Algorítmico

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Criação do guia do passo 5 |

---

## 🎯 Objetivo

Implementar seleção de equipamento inicial usando Factory Pattern e Builder Pattern.

---

## 🏗️ Design Pattern: Factory + Builder

### Implementação

```cpp
// Passo 5: Aplicar Equipamento Inicial
FCharacterBuilder& FCharacterBuilder::ApplyStartingEquipment()
{
    // 1. Obter equipamento inicial da classe
    TArray<FName> ClassEquipment = GetClassStartingEquipment(CharacterData.SelectedClass);

    // 2. Obter equipamento inicial do background
    TArray<FName> BackgroundEquipment = GetBackgroundStartingEquipment(
        CharacterData.SelectedBackground);

    // 3. Usar Factory para criar itens
    for (const FName& ItemName : ClassEquipment)
    {
        FItem* Item = FItemFactory::CreateItem(ItemName);
        if (Item)
        {
            CharacterData.Inventory.Add(Item);
        }
    }

    for (const FName& ItemName : BackgroundEquipment)
    {
        FItem* Item = FItemFactory::CreateItem(ItemName);
        if (Item)
        {
            CharacterData.Inventory.Add(Item);
        }
    }

    // 4. Equipar itens padrão (se aplicável)
    EquipDefaultItems(CharacterData);

    return *this;
}
```

---

## 🔄 Fluxo Completo

```
1. Builder obtém equipamento da classe → GetClassStartingEquipment()
2. Builder obtém equipamento do background → GetBackgroundStartingEquipment()
3. Factory cria itens → FItemFactory::CreateItem()
4. Builder adiciona ao inventário → CharacterData.Inventory.Add()
5. Builder equipa itens padrão → EquipDefaultItems()
```

---

## 🔗 Referências

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💻 Implementação (TDD)</b></summary>

> - [Character Creation Algorithm](02-TDD/05-guias/algoritmicos/character-creation/04-regras-dnd/criacao/character-creation-algorithm) - Algoritmo técnico
> - [Design Patterns](02-TDD/05-guias/algoritmicos/character-creation/02-TDD/05-guias/algoritmicos/character-creation/design-patterns) - Padrões utilizados

>___
</details>

---

**Navegação:** [← Passo 4: Describe](02-TDD/05-guias/algoritmicos/character-creation/02-TDD/05-guias/algoritmicos/character-creation/passo-4-describe) | [→ Design Patterns](02-TDD/05-guias/algoritmicos/character-creation/02-TDD/05-guias/algoritmicos/character-creation/design-patterns)

**Última atualização:** 2024-12-27

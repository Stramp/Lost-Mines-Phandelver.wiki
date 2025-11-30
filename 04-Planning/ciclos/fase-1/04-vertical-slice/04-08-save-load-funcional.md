# Ciclo 4.8: Sistema de Save/Load Funcional MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, save, load, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Estender sistema de save/load para salvar dados do jogo (posição, inventário, quests).
>
> **Critério de Sucesso:** Sistema salva e carrega posição, inventário e progresso de quests.
>
> **Tempo Estimado:** 8-10 horas (soma das micro-tarefas: 10h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 1.6 (Sistema de Salvamento MVP)
> - Ciclo 4.7 (Sistema de Inventário Básico MVP)
> - Ciclo 4.6 (Sistema de Diálogo Básico MVP)

>___
</details>

---

## 🎯 MVP: Save/Load Funcional Completo

### Micro-Tarefas

- [ ] **4.8.1** Estender SaveGame com dados do jogo (2h)
  - Adicionar propriedades ao SaveGame
  - Definir estrutura de dados
  - Verificar estrutura

- [ ] **4.8.2** Implementar salvar posição do personagem (1h)
  - Salvar localização (X, Y, Z)
  - Salvar rotação
  - Testar salvamento
  - Verificar salvamento

- [ ] **4.8.3** Implementar salvar inventário (2h)
  - Serializar inventário
  - Salvar itens e quantidades
  - Testar salvamento
  - Verificar salvamento

- [ ] **4.8.4** Implementar salvar progresso de quests (2h)
  - Serializar quests ativas
  - Salvar progresso de objetivos
  - Testar salvamento
  - Verificar salvamento

- [ ] **4.8.5** Implementar carregar todos os dados (2h)
  - Carregar posição
  - Carregar inventário
  - Carregar quests
  - Testar carregamento

- [ ] **4.8.6** Testar save/load completo (1h)
  - Testar salvar completo
  - Testar carregar completo
  - Verificar integridade dos dados
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de save/load funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Save/Load](01-GDD/02-mecanicas/save-load) - Sistema de salvamento
- [TDD: Save System](02-TDD/01-arquitetura/sistemas) - Sistema técnico de salvamento
- [TDD: SaveGame](02-TDD/02-api/components) - Classe SaveGame

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo Save/Load (Alinhado com Compêndio)

**Sistema de Salvamento:**

```
CLASS SaveGameSystem
    FUNCTION SaveGame(SlotName: STRING) RETURNS BOOLEAN
        SaveData = New SaveGameData()
        
        // Salvar posição
        SaveData.PlayerPosition = PlayerCharacter.GetActorLocation()
        SaveData.PlayerRotation = PlayerCharacter.GetActorRotation()
        
        // Salvar inventário
        FOR EACH Item IN Inventory.Items DO
            SaveData.InventoryItems.Add(Item.Serialize())
        END FOR
        
        // Salvar quests
        FOR EACH Quest IN QuestSystem.ActiveQuests DO
            SaveData.Quests.Add(Quest.Serialize())
        END FOR
        
        // Salvar em arquivo
        IF USaveGame::SaveGameToSlot(SaveData, SlotName) THEN
            ShowNotification("Jogo salvo")
            RETURN TRUE
        ELSE
            ShowError("Erro ao salvar")
            RETURN FALSE
        END IF
    END FUNCTION
    
    FUNCTION LoadGame(SlotName: STRING) RETURNS BOOLEAN
        SaveData = USaveGame::LoadGameFromSlot(SlotName)
        IF SaveData == NULL THEN
            RETURN FALSE
        END IF
        
        // Carregar posição
        PlayerCharacter.SetActorLocation(SaveData.PlayerPosition)
        PlayerCharacter.SetActorRotation(SaveData.PlayerRotation)
        
        // Carregar inventário
        FOR EACH ItemData IN SaveData.InventoryItems DO
            Inventory.AddItem(ItemData.Deserialize())
        END FOR
        
        // Carregar quests
        FOR EACH QuestData IN SaveData.Quests DO
            QuestSystem.RestoreQuest(QuestData)
        END FOR
        
        RETURN TRUE
    END FUNCTION
END CLASS
```

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] SaveGame estendido
- [ ] Salvar posição funciona
- [ ] Salvar inventário funciona
- [ ] Salvar quests funciona
- [ ] Carregar todos os dados funciona
- [ ] Testes passam

**Validação:** Sistema deve salvar e carregar corretamente posição, inventário e progresso de quests, mantendo integridade dos dados.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar múltiplos slots de save
- **Expansão 2:** Adicionar autosave em checkpoints
- **Expansão 3:** Adicionar versionamento de saves para compatibilidade

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.9:** HUD Básico MVP
- **Ciclo 4.10:** Teste Completo da Vertical Slice

---

**Última atualização:** 2024-12-27


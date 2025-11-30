# Lógica de EditCondition para Arrays em Multiclass

## Passo a Passo - Progression Array

### 1. Criar Flag Calculada (Invisível)
```cpp
/**
 * Flag calculada: indica se Progression pode ser editado.
 * true se Name != NAME_None E LevelInClass > 0, false caso contrário.
 * Usado para desabilitar botão "+" do array Progression no editor.
 */
UPROPERTY(meta = (Hidden))
bool bCanEditProgression = false;
```

**Características:**
- `meta = (Hidden)` - Completamente invisível no editor
- Calculada automaticamente (não editável)
- Usada apenas para EditCondition

### 2. Aplicar EditCondition no Array
```cpp
UPROPERTY(HideEditConditionToggle, EditAnywhere, BlueprintReadWrite, Category = "Class",
          meta = (EditCondition = "bCanEditProgression", EditConditionHides))
TArray<FMulticlassProgressEntry> Progression;
```

**Características:**
- `HideEditConditionToggle` - Esconde o toggle do EditCondition
- `EditCondition = "bCanEditProgression"` - Desabilita botão "+" quando false
- `EditConditionHides` - Esconde o array completamente quando false

### 3. Atualizar Flag nos Handlers

**HandleLevelInClassChange:**
```cpp
// Atualiza flag bCanEditProgression (desabilita botão "+" no editor)
Entry.ClassData.bCanEditProgression = FMulticlassHelpers::CanProcessProgression(ClassName, LevelInClass);
```

**HandleMulticlassClassNameChange:**
```cpp
// Atualiza flag bCanEditProgression (desabilita botão "+" no editor)
Entry.ClassData.bCanEditProgression =
    FMulticlassHelpers::CanProcessProgression(Entry.ClassData.Name, Entry.ClassData.LevelInClass);
```

### 4. Atualizar Flag no CorrectionApplier

**ApplyClearArray:**
```cpp
// Atualiza flag após limpar
const FName ClassName = Asset->Multiclass[ArrayIndex].ClassData.Name;
const int32 LevelInClass = Asset->Multiclass[ArrayIndex].ClassData.LevelInClass;
Asset->Multiclass[ArrayIndex].ClassData.bCanEditProgression =
    FMulticlassHelpers::CanProcessProgression(ClassName, LevelInClass);
```

**ApplyAdjustValue:**
```cpp
// Atualiza flag bCanEditProgression após ajustar LevelInClass
if (Correction.PropertyName == GET_MEMBER_NAME_CHECKED(FMulticlassClassData, LevelInClass))
{
    if (Correction.ArrayIndex >= 0 && Correction.ArrayIndex < Asset->Multiclass.Num())
    {
        const FName ClassName = Asset->Multiclass[Correction.ArrayIndex].ClassData.Name;
        Asset->Multiclass[Correction.ArrayIndex].ClassData.bCanEditProgression =
            FMulticlassHelpers::CanProcessProgression(ClassName, Correction.NewValue);
    }
}
```

### 5. Atualizar Flag no Boot (PostLoad)
```cpp
// Atualiza flags bCanEditProgression para todas as entradas (após validação)
for (int32 i = 0; i < Multiclass.Num(); ++i)
{
    const FName ClassName = Multiclass[i].ClassData.Name;
    const int32 LevelInClass = Multiclass[i].ClassData.LevelInClass;
    Multiclass[i].ClassData.bCanEditProgression =
        FMulticlassHelpers::CanProcessProgression(ClassName, LevelInClass);
}
```

## Regra de Validação

**CanProcessProgression:**
```cpp
bool FMulticlassHelpers::CanProcessProgression(FName ClassName, int32 LevelInClass)
{
    // Progression só pode ser processada se há classe válida e nível > 0
    return ClassName != NAME_None && LevelInClass > 0;
}
```

**Regra:** `Name != NAME_None` E `LevelInClass > 0`

## Aplicar Mesma Lógica para Proficiencies

**Regra:** Mesma regra do Progression - `Name != NAME_None` E `LevelInClass > 0`

**Passos:**
1. Adicionar `bCanEditProficiencies` (invisível)
2. Aplicar `EditCondition` no Proficiencies com `HideEditConditionToggle`
3. Atualizar flag nos mesmos handlers (HandleLevelInClassChange, HandleMulticlassClassNameChange)
4. Atualizar flag no CorrectionApplier (se necessário)
5. Atualizar flag no boot (PostLoad)

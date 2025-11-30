# Análise de Arquitetura: NPCs e Monsters

## 📊 Resumo Executivo

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Objetivo da Análise</b></summary>

> Esta análise investiga se o `CharacterSheetDataAsset` atual pode ser usado para criar NPCs (vendedores, figurinistas, etc.) e Monsters, ou se devemos criar Data Assets separados seguindo os princípios de Clean Code e a arquitetura do projeto.
>
> **Contexto:**
> - NPCs podem ou não ter interação com jogadores (quests, vendas, trocas)
> - NPCs podem não ter classe (ex: vendedor comum)
> - Monsters têm fichas ligeiramente diferentes de players em D&D 5e
> - Arquitetura atual baseada em Data-Driven Design e Component-Based Architecture

</details>

---

## 🔍 Análise do CharacterSheetDataAsset Atual

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Estrutura Atual do CharacterSheetDataAsset</b></summary>

> O `CharacterSheetDataAsset` atual possui:
>
> **Propriedades Principais:**
> - `CharacterName`, `CharacterDescription`, `TotalLevel`
> - `SelectedRace`, `SelectedSubrace`, `SelectedBackground`
> - `AbilityScores` (Point Buy System - 27 pontos)
> - `ClassLevels` (TArray<FClassLevelEntry> - multi-classing)
> - `AvailableFeatures`, `Proficiencies` (calculados)
> - Variant Human choices (feat, skill, ability scores)
>
> **Características:**
> - ✅ Sistema Point Buy (27 pontos, scores 8-15)
> - ✅ Multi-classing suportado
> - ✅ Validações em tempo real no editor
> - ✅ Data-Driven (usa Data Tables)
> - ✅ Editor-Friendly (validação em PostEditChangeProperty)
>
> **Limitações Identificadas:**
> - ❌ **Classe obrigatória:** Sistema assume que personagem tem classe(es)
> - ❌ **Point Buy obrigatório:** NPCs podem ter scores fixos (não Point Buy)
> - ❌ **Multi-classing complexo:** NPCs simples podem não precisar
> - ❌ **Features de classe:** NPCs podem não ter features de classe
> - ❌ **Variant Human específico:** Lógica específica para players

</details>

---

## 📚 Referências: D&D 5e NPCs vs Monsters

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎲 D&D 5e: Estrutura de NPCs</b></summary>

> **NPCs em D&D 5e (NPC Stat Blocks):**
>
> **Características Comuns:**
> - ✅ Ability Scores fixos (não Point Buy)
> - ✅ Nível/CR (Challenge Rating) ao invés de classes
> - ✅ Features simplificadas (não todas as features de classe)
> - ✅ Proficiências básicas
> - ✅ Pode ou não ter raça (Commoner, Guard, Merchant)
> - ✅ HP calculado diferente (Hit Dice fixos)
>
> **Exemplos de NPCs:**
> - **Commoner:** CR 0, Ability Scores fixos (10 em tudo), sem classe
> - **Guard:** CR 1/8, Ability Scores fixos, sem classe, proficiencies básicas
> - **Merchant:** CR 0, Ability Scores fixos, sem classe, pode ter skills comerciais
> - **Noble:** CR 1/8, Ability Scores fixos, sem classe, proficiencies sociais
>
> **NPCs com Classes (Raros):**
> - Alguns NPCs importantes podem ter classes (ex: Wizard NPC, Fighter NPC)
> - Mas a maioria dos NPCs não tem classes completas
>
> **Conclusão:** NPCs geralmente **não usam classes**, usam stat blocks simplificados.

</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>👹 D&D 5e: Estrutura de Monsters</b></summary>

> **Monsters em D&D 5e (Monster Stat Blocks):**
>
> **Características Principais:**
> - ✅ **Challenge Rating (CR)** ao invés de nível
> - ✅ Ability Scores fixos (não Point Buy)
> - ✅ **Hit Dice** diferentes (d8, d10, d12, d20)
> - ✅ **Armor Class** pode ser natural (não apenas armor)
> - ✅ **Speed** pode incluir fly, swim, climb
> - ✅ **Actions** específicas (não baseadas em classe)
> - ✅ **Traits** e **Legendary Actions** (monsters especiais)
> - ✅ **Resistances/Immunities** (fogo, frio, etc.)
> - ❌ **Não usa classes** (exceto humanoids especiais)
> - ❌ **Não usa Point Buy**
> - ❌ **Não usa multi-classing**
>
> **Diferenças Principais de Players:**
> 1. **CR vs Level:** Monsters usam Challenge Rating, não nível de classe
> 2. **Hit Dice:** Monsters podem ter d20 Hit Dice, players só d6-d12
> 3. **Actions:** Monsters têm actions customizadas, não baseadas em classe
> 4. **Proficiencies:** Monsters têm proficiencies fixas, não baseadas em classe
> 5. **Features:** Monsters têm traits únicos, não features de classe
>
> **Conclusão:** Monsters têm estrutura **completamente diferente** de players.

</details>

---

## 🏗️ Análise de Arquitetura: Soluções Propostas

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Opção 1: Usar CharacterSheetDataAsset para NPCs (Modificado)</b></summary>

> **Proposta:** Tornar classe opcional no `CharacterSheetDataAsset` atual.
>
> **Vantagens:**
> - ✅ Reutiliza código existente
> - ✅ Mantém arquitetura atual
> - ✅ NPCs podem ter classe se necessário
> - ✅ Menos duplicação de código
>
> **Desvantagens:**
> - ❌ **Violação de SRP:** Uma classe fazendo duas coisas (players e NPCs)
> - ❌ **Complexidade desnecessária:** NPCs simples não precisam de Point Buy, multi-classing
> - ❌ **Validações confusas:** Validações de Point Buy não fazem sentido para NPCs
> - ❌ **Editor confuso:** Designers vão ver campos irrelevantes (Point Buy, multi-classing)
> - ❌ **Manutenção difícil:** Mudanças em players podem quebrar NPCs
>
> **Avaliação Clean Code:**
> - ❌ **Violação de Single Responsibility Principle:** Classe fazendo duas coisas diferentes
> - ❌ **Violação de Interface Segregation:** NPCs forçados a usar interface de players
> - ❌ **Violação de Open/Closed Principle:** Modificar classe existente ao invés de estender
>
> **Conclusão:** ❌ **NÃO RECOMENDADO** - Viola Clean Code e arquitetura do projeto.

</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Opção 2: Criar NPCDataAsset Separado</b></summary>

> **Proposta:** Criar `UNPCDataAsset` separado, herdando de base comum ou usando composição.
>
> **Estrutura Proposta:**
>
> ```cpp
> // Base comum para dados compartilhados
> UCLASS(BlueprintType)
> class MYPROJECT2_API UBaseCharacterDataAsset : public UDataAsset
> {
>     GENERATED_BODY()
>
> public:
>     // Dados comuns: nome, descrição, raça, ability scores
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     FName CharacterName;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     FName SelectedRace;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TMap<FName, int32> AbilityScores; // Scores fixos, não Point Buy
> };
>
> // NPC específico
> UCLASS(BlueprintType)
> class MYPROJECT2_API UNPCDataAsset : public UBaseCharacterDataAsset
> {
>     GENERATED_BODY()
>
> public:
>     // NPCs podem ter classe opcional
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     bool bHasClass = false;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly,
>               meta = (EditCondition = "bHasClass"))
>     FClassLevelEntry ClassLevel; // Apenas uma classe, não multi-classing
>
>     // NPCs não usam Point Buy
>     // Ability Scores são fixos (editados diretamente)
> };
> ```
>
> **Vantagens:**
> - ✅ **SRP:** Cada Data Asset tem responsabilidade única
> - ✅ **Interface limpa:** NPCs só veem campos relevantes
> - ✅ **Validações específicas:** Validações apropriadas para NPCs
> - ✅ **Editor-friendly:** Designers não veem campos irrelevantes
> - ✅ **Manutenção fácil:** Mudanças em players não afetam NPCs
> - ✅ **Extensível:** Fácil adicionar campos específicos de NPCs
>
> **Desvantagens:**
> - ⚠️ Duplicação de código comum (raça, ability scores)
> - ⚠️ Precisa manter sincronização de helpers comuns
>
> **Solução para Duplicação:**
> - ✅ Usar helpers em `Utils/` (já temos `CharacterSheetHelpers`)
> - ✅ Criar `BaseCharacterHelpers` para lógica comum
> - ✅ Composição ao invés de herança (preferível)
>
> **Avaliação Clean Code:**
> - ✅ **SRP:** Cada classe tem responsabilidade única
> - ✅ **Open/Closed:** Extensível sem modificar base
> - ✅ **Interface Segregation:** NPCs só veem o que precisam
>
> **Conclusão:** ✅ **RECOMENDADO** - Segue Clean Code e arquitetura.

</details>

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Opção 3: Criar MonsterDataAsset Separado</b></summary>

> **Proposta:** Criar `UMonsterDataAsset` completamente separado para monsters.
>
> **Estrutura Proposta:**
>
> ```cpp
> UCLASS(BlueprintType)
> class MYPROJECT2_API UMonsterDataAsset : public UDataAsset
> {
>     GENERATED_BODY()
>
> public:
>     // Dados básicos
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     FName MonsterName;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 ChallengeRating = 0; // CR ao invés de Level
>
>     // Ability Scores fixos
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TMap<FName, int32> AbilityScores;
>
>     // Hit Dice (diferente de players)
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 HitDiceCount = 1;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 HitDiceSize = 8; // d8, d10, d12, d20
>
>     // Armor Class (pode ser natural)
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 ArmorClass = 10;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     bool bNaturalArmor = false;
>
>     // Speed (pode incluir fly, swim, climb)
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 WalkSpeed = 30;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 FlySpeed = 0;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     int32 SwimSpeed = 0;
>
>     // Resistances/Immunities
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TArray<FName> DamageResistances;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TArray<FName> DamageImmunities;
>
>     // Traits e Actions (customizados, não baseados em classe)
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TArray<FMonsterTrait> Traits;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TArray<FMonsterAction> Actions;
>
>     // Legendary Actions (monsters especiais)
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly)
>     TArray<FMonsterAction> LegendaryActions;
> };
> ```
>
> **Vantagens:**
> - ✅ **SRP:** Estrutura específica para monsters
> - ✅ **D&D 5e fiel:** Segue estrutura oficial de Monster Manual
> - ✅ **Editor-friendly:** Campos apropriados para monsters
> - ✅ **Extensível:** Fácil adicionar traits, actions customizadas
> - ✅ **Performance:** Não carrega lógica desnecessária de classes
>
> **Desvantagens:**
> - ⚠️ Não compartilha código com players (mas isso é correto - são diferentes)
>
> **Avaliação Clean Code:**
> - ✅ **SRP:** Responsabilidade única (monsters)
> - ✅ **Separation of Concerns:** Monsters separados de players
>
> **Conclusão:** ✅ **RECOMENDADO** - Estrutura completamente diferente justifica separação.

</details>

---

## 🎯 Recomendação Final

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>✅ Arquitetura Recomendada</b></summary>

> **Decisão:** Criar **3 Data Assets separados** seguindo Single Responsibility Principle:
>
> 1. **`UCharacterSheetDataAsset`** (existente) - Para **Players**
> 2. **`UNPCDataAsset`** (novo) - Para **NPCs**
> 3. **`UMonsterDataAsset`** (novo) - Para **Monsters**
>
> **Justificativa:**
>
> - ✅ **SRP:** Cada Data Asset tem responsabilidade única e clara
> - ✅ **Interface Segregation:** Cada tipo só vê campos relevantes
> - ✅ **Editor-Friendly:** Designers não veem campos irrelevantes
> - ✅ **Manutenção:** Mudanças em um tipo não afetam outros
> - ✅ **Extensibilidade:** Fácil adicionar campos específicos
> - ✅ **D&D 5e fiel:** Segue estrutura oficial do sistema
>
> **Compartilhamento de Código:**
>
> - ✅ **Helpers comuns:** `CharacterSheetHelpers` para lógica compartilhada (raça, ability scores)
> - ✅ **Data Tables:** Mesmos Data Tables (RaceDataTable, etc.)
> - ✅ **Components:** `CharacterDataComponent` pode ser usado por todos (dados runtime)
> - ✅ **Validators/Updaters:** Criar módulos específicos para cada tipo
>
> **Estrutura de Diretórios Proposta:**
>
> ```
> Source/MyProject2/Characters/Data/
> ├── CharacterSheetDataAsset.h/cpp (Players - existente)
> ├── NPCDataAsset.h/cpp (NPCs - novo)
> ├── MonsterDataAsset.h/cpp (Monsters - novo)
> ├── Handlers/
> │   ├── CharacterSheetDataAssetHandlers.h/cpp (Players)
> │   ├── NPCDataAssetHandlers.h/cpp (NPCs)
> │   └── MonsterDataAssetHandlers.h/cpp (Monsters)
> ├── Validators/
> │   ├── CharacterSheetDataAssetValidators.h/cpp (Players)
> │   ├── NPCDataAssetValidators.h/cpp (NPCs)
> │   └── MonsterDataAssetValidators.h/cpp (Monsters)
> └── Updaters/
>     ├── CharacterSheetDataAssetUpdaters.h/cpp (Players)
>     ├── NPCDataAssetUpdaters.h/cpp (NPCs)
>     └── MonsterDataAssetUpdaters.h/cpp (Monsters)
> ```

</details>

---

## 📋 Detalhamento: NPCDataAsset

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Estrutura Proposta: UNPCDataAsset</b></summary>

> **Características:**
>
> - ✅ Ability Scores fixos (editados diretamente, não Point Buy)
> - ✅ Classe opcional (pode ter ou não)
> - ✅ Sem multi-classing (apenas uma classe se tiver)
> - ✅ Background opcional
> - ✅ Proficiências básicas (raça + background + classe opcional)
> - ✅ Features simplificadas (não todas as features de classe)
>
> **Estrutura de Código:**
>
> ```cpp
> UCLASS(BlueprintType)
> class MYPROJECT2_API UNPCDataAsset : public UDataAsset
> {
>     GENERATED_BODY()
>
> public:
>     // ============================================================================
>     // Basic Info
>     // ============================================================================
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Basic Info")
>     FName CharacterName = TEXT("NPC Name");
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Basic Info")
>     FText CharacterDescription = FText::GetEmpty();
>
>     // ============================================================================
>     // Race & Background
>     // ============================================================================
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Race & Background",
>               meta = (GetOptions = "GetRaceNames"))
>     FName SelectedRace = NAME_None;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Race & Background",
>               meta = (GetOptions = "GetSubraceNames"))
>     FName SelectedSubrace = NAME_None;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Race & Background",
>               meta = (GetOptions = "GetBackgroundNames"))
>     FName SelectedBackground = NAME_None;
>
>     // ============================================================================
>     // Ability Scores (Fixed, not Point Buy)
>     // ============================================================================
>
>     /** Ability scores fixos (editados diretamente, não Point Buy) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Ability Scores")
>     TMap<FName, int32> AbilityScores; // Scores fixos, não FAbilityScoreEntry
>
>     // ============================================================================
>     // Class (Optional)
>     // ============================================================================
>
>     /** NPC pode ter classe ou não */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Class")
>     bool bHasClass = false;
>
>     /** Classe do NPC (se bHasClass = true) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Class",
>               meta = (GetOptions = "GetClassNames", EditCondition = "bHasClass"))
>     FName ClassName = NAME_None;
>
>     /** Nível na classe (apenas uma classe, não multi-classing) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Class",
>               meta = (ClampMin = "1", ClampMax = "20", EditCondition = "bHasClass"))
>     int32 ClassLevel = 1;
>
>     /** Subclasse (se aplicável) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Class",
>               meta = (GetOptions = "GetSubclassNames", GetOptionsParam = "ClassName",
>                       EditCondition = "bHasClass"))
>     FName SubclassName = NAME_None;
>
>     // ============================================================================
>     // Calculated (Read-only)
>     // ============================================================================
>
>     /** Proficiências do NPC (raça + background + classe opcional) */
>     UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Calculated")
>     TArray<FName> Proficiencies;
>
>     /** Features disponíveis (simplificadas, não todas de classe) */
>     UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Calculated")
>     TArray<FName> AvailableFeatures;
>
> #if WITH_EDITOR
>     virtual void PostEditChangeProperty(FPropertyChangedEvent &PropertyChangedEvent) override;
>
>     // GetOptions functions (similar a CharacterSheetDataAsset)
>     UFUNCTION(CallInEditor)
>     TArray<FName> GetRaceNames() const;
>
>     // ... outras funções GetOptions
> #endif
> };
> ```
>
> **Validações Específicas:**
>
> - ✅ Ability Scores entre 1-30 (sem validação de Point Buy)
> - ✅ Se `bHasClass = true`, `ClassName` não pode ser `NAME_None`
> - ✅ `ClassLevel` entre 1-20 (se tiver classe)
> - ✅ Proficiências calculadas de raça + background + classe (se tiver)
>
> **Helpers Reutilizáveis:**
>
> - ✅ `CharacterSheetHelpers::GetAllRaceNames()` - Reutiliza
> - ✅ `CharacterSheetHelpers::GetAvailableSubraces()` - Reutiliza
> - ✅ `CharacterSheetHelpers::GetAllClassNames()` - Reutiliza
> - ✅ `CharacterSheetHelpers::GetAvailableSubclasses()` - Reutiliza
> - ✅ `CalculationHelpers::CalculateRacialBonuses()` - Reutiliza (se necessário)
> - ✅ `CalculationHelpers::CalculateProficiencies()` - Reutiliza

</details>

---

## 📋 Detalhamento: MonsterDataAsset

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>👹 Estrutura Proposta: UMonsterDataAsset</b></summary>

> **Características:**
>
> - ✅ Challenge Rating (CR) ao invés de nível
> - ✅ Ability Scores fixos
> - ✅ Hit Dice customizáveis (d8, d10, d12, d20)
> - ✅ Armor Class (pode ser natural)
> - ✅ Speed (walk, fly, swim, climb)
> - ✅ Resistances/Immunities
> - ✅ Traits e Actions customizados
> - ✅ Legendary Actions (monsters especiais)
> - ❌ Não usa classes
> - ❌ Não usa Point Buy
> - ❌ Não usa multi-classing
>
> **Estrutura de Código:**
>
> ```cpp
> // Structs para Monster
> USTRUCT(BlueprintType)
> struct MYPROJECT2_API FMonsterTrait
> {
>     GENERATED_BODY()
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     FName TraitName;
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     FText Description;
> };
>
> USTRUCT(BlueprintType)
> struct MYPROJECT2_API FMonsterAction
> {
>     GENERATED_BODY()
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     FName ActionName;
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     FText Description;
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     int32 DamageDice = 0; // Ex: 2d6
>
>     UPROPERTY(EditAnywhere, BlueprintReadWrite)
>     int32 DamageBonus = 0;
> };
>
> UCLASS(BlueprintType)
> class MYPROJECT2_API UMonsterDataAsset : public UDataAsset
> {
>     GENERATED_BODY()
>
> public:
>     // ============================================================================
>     // Basic Info
>     // ============================================================================
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Basic Info")
>     FName MonsterName = TEXT("Monster Name");
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Basic Info")
>     FText MonsterDescription = FText::GetEmpty();
>
>     /** Challenge Rating (CR) - 0 a 30+ */
>      * CR 0 = muito fraco, CR 30 = muito forte
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Basic Info",
>               meta = (ClampMin = "0", ClampMax = "30"))
>     int32 ChallengeRating = 0;
>
>     // ============================================================================
>     // Ability Scores (Fixed)
>     // ============================================================================
>
>     /** Ability scores fixos do monster */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Ability Scores")
>     TMap<FName, int32> AbilityScores;
>
>     // ============================================================================
>     // Combat Stats
>     // ============================================================================
>
>     /** Hit Dice count (ex: 5d8 = 5 Hit Dice de d8) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Combat",
>               meta = (ClampMin = "1"))
>     int32 HitDiceCount = 1;
>
>     /** Hit Dice size (8 = d8, 10 = d10, 12 = d12, 20 = d20) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Combat",
>               meta = (ClampMin = "4", ClampMax = "20"))
>     int32 HitDiceSize = 8;
>
>     /** Armor Class */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Combat",
>               meta = (ClampMin = "0", ClampMax = "30"))
>     int32 ArmorClass = 10;
>
>     /** Se AC é natural (não armor) */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Combat")
>     bool bNaturalArmor = false;
>
>     // ============================================================================
>     // Speed
>     // ============================================================================
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Speed",
>               meta = (ClampMin = "0"))
>     int32 WalkSpeed = 30;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Speed",
>               meta = (ClampMin = "0"))
>     int32 FlySpeed = 0;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Speed",
>               meta = (ClampMin = "0"))
>     int32 SwimSpeed = 0;
>
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Speed",
>               meta = (ClampMin = "0"))
>     int32 ClimbSpeed = 0;
>
>     // ============================================================================
>     // Resistances & Immunities
>     // ============================================================================
>
>     /** Tipos de dano que o monster resiste (meio dano) */
>      * Ex: "Fire", "Cold", "Lightning", "Bludgeoning", etc.
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Defenses")
>     TArray<FName> DamageResistances;
>
>     /** Tipos de dano que o monster é imune (zero dano) */
>      * Ex: "Fire", "Cold", "Poison", etc.
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Defenses")
>     TArray<FName> DamageImmunities;
>
>     /** Condições que o monster é imune */
>      * Ex: "Charmed", "Frightened", "Poisoned", etc.
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Defenses")
>     TArray<FName> ConditionImmunities;
>
>     // ============================================================================
>     // Traits & Actions
>     // ============================================================================
>
>     /** Traits especiais do monster (não baseados em classe) */
>      * Ex: "Keen Smell", "Pack Tactics", "Regeneration"
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Abilities")
>     TArray<FMonsterTrait> Traits;
>
>     /** Actions do monster (não baseadas em classe) */
>      * Ex: "Bite", "Claw", "Breath Weapon"
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Abilities")
>     TArray<FMonsterAction> Actions;
>
>     /** Legendary Actions (monsters especiais, CR 10+) */
>      * Ex: "Tail Attack", "Wing Attack"
>      */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Abilities")
>     TArray<FMonsterAction> LegendaryActions;
>
>     /** Número de Legendary Actions por turno */
>     UPROPERTY(EditDefaultsOnly, BlueprintReadOnly, Category = "Abilities",
>               meta = (ClampMin = "0", ClampMax = "5"))
>     int32 LegendaryActionCount = 0;
>
> #if WITH_EDITOR
>     virtual void PostEditChangeProperty(FPropertyChangedEvent &PropertyChangedEvent) override;
> #endif
> };
> ```
>
> **Validações Específicas:**
>
> - ✅ CR entre 0-30
> - ✅ Hit Dice size entre 4-20 (d4, d6, d8, d10, d12, d20)
> - ✅ Armor Class entre 0-30
> - ✅ Speed >= 0
> - ✅ Ability Scores entre 1-30
>
> **Helpers Específicos:**
>
> - ✅ `MonsterHelpers::CalculateHP()` - Calcula HP baseado em Hit Dice
> - ✅ `MonsterHelpers::CalculateProficiencyBonus()` - Baseado em CR, não nível
> - ✅ `MonsterHelpers::ValidateCR()` - Valida Challenge Rating

</details>

---

## 🔄 Compartilhamento de Código e Helpers

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Estratégia de Reutilização</b></summary>

> **Princípio:** Seguir DRY (Don't Repeat Yourself) sem violar SRP.
>
> **Helpers Comuns (Utils/):**
>
> - ✅ **`CharacterSheetHelpers`** (existente):
>   - `GetAllRaceNames()` - Usado por Players, NPCs
>   - `GetAvailableSubraces()` - Usado por Players, NPCs
>   - `GetAllClassNames()` - Usado por Players, NPCs
>   - `GetAvailableSubclasses()` - Usado por Players, NPCs
>   - `GetAllBackgroundNames()` - Usado por Players, NPCs
>   - `CalculateRacialBonuses()` - Usado por Players, NPCs
>
> - ✅ **`CalculationHelpers`** (existente):
>   - `CalculateAbilityModifier()` - Usado por todos
>   - `CalculateProficiencyBonus()` - Usado por Players, NPCs (baseado em nível)
>   - `CalculateFinalAbilityScore()` - Usado por Players, NPCs
>
> - 🆕 **`MonsterHelpers`** (novo):
>   - `CalculateMonsterHP()` - Específico para monsters (Hit Dice)
>   - `CalculateMonsterProficiencyBonus()` - Baseado em CR, não nível
>   - `ValidateChallengeRating()` - Validação específica
>
> **Data Tables Compartilhados:**
>
> - ✅ `RaceDataTable` - Players, NPCs (monsters podem ter raça se humanoid)
> - ✅ `ClassDataTable` - Players, NPCs (monsters não usam)
> - ✅ `BackgroundDataTable` - Players, NPCs (monsters não usam)
> - ✅ `FeatDataTable` - Players, NPCs (monsters não usam)
>
> **Components Compartilhados:**
>
> - ✅ **`CharacterDataComponent`** (existente):
>   - Pode ser usado por Players, NPCs, Monsters
>   - Armazena dados runtime replicáveis
>   - Cada tipo inicializa com seus dados específicos
>
> **Módulos Específicos:**
>
> - ✅ **Handlers/Validators/Updaters:**
>   - Cada tipo tem seus próprios módulos
>   - Lógica específica para cada tipo
>   - Não compartilham código (são diferentes)

</details>

---

## 📊 Comparação: Players vs NPCs vs Monsters

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📈 Tabela Comparativa</b></summary>

> | Característica | Players | NPCs | Monsters |
> |----------------|---------|------|----------|
> | **Ability Scores** | Point Buy (27 pts, 8-15) | Fixos (editados) | Fixos (editados) |
> | **Classes** | Obrigatório (multi-classing) | Opcional (uma classe) | Não usa |
> | **Nível/CR** | Nível (1-20) | Nível (1-20, se classe) | CR (0-30+) |
> | **Hit Dice** | d6-d12 (baseado em classe) | d6-d12 (se classe) | d4-d20 (customizável) |
> | **Point Buy** | ✅ Sim | ❌ Não | ❌ Não |
> | **Multi-classing** | ✅ Sim | ❌ Não | ❌ Não |
> | **Background** | ✅ Obrigatório | ⚠️ Opcional | ❌ Não usa |
> | **Feats** | ✅ Sim (níveis 4,8,12,16,19) | ⚠️ Raro | ❌ Não usa |
> | **Proficiencies** | Raça + Classe + Background | Raça + Background + Classe (opcional) | Fixas (customizadas) |
> | **Features** | Todas de classe | Simplificadas | Traits customizados |
> | **Actions** | Baseadas em classe | Baseadas em classe (se tiver) | Customizadas |
> | **Resistances** | Raro (raça/feat) | Raro | Comum |
> | **Legendary Actions** | ❌ Não | ❌ Não | ✅ Sim (CR 10+) |
>
> **Conclusão:** Estruturas suficientemente diferentes para justificar Data Assets separados.

</details>

---

## 🎯 Plano de Implementação

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Fases de Implementação</b></summary>

> **Fase 1: NPCDataAsset (Prioridade Alta)**
>
> 1. ✅ Criar `UNPCDataAsset.h/cpp`
> 2. ✅ Criar `NPCDataAssetHandlers.h/cpp`
> 3. ✅ Criar `NPCDataAssetValidators.h/cpp`
> 4. ✅ Criar `NPCDataAssetUpdaters.h/cpp`
> 5. ✅ Criar `NPCDataAssetGetOptions.h/cpp`
> 6. ✅ Reutilizar helpers existentes (`CharacterSheetHelpers`)
> 7. ✅ Testar no editor
>
> **Fase 2: MonsterDataAsset (Prioridade Média)**
>
> 1. ✅ Criar structs (`FMonsterTrait`, `FMonsterAction`)
> 2. ✅ Criar `UMonsterDataAsset.h/cpp`
> 3. ✅ Criar `MonsterDataAssetHandlers.h/cpp`
> 4. ✅ Criar `MonsterDataAssetValidators.h/cpp`
> 5. ✅ Criar `MonsterDataAssetUpdaters.h/cpp`
> 6. ✅ Criar `MonsterHelpers.h/cpp` (novos helpers)
> 7. ✅ Testar no editor
>
> **Fase 3: Integração com Components**
>
> 1. ✅ Atualizar `CharacterSheetComponent` para suportar NPCDataAsset
> 2. ✅ Criar `MonsterComponent` (ou estender existente)
> 3. ✅ Atualizar `CharacterDataComponent` se necessário
> 4. ✅ Testar inicialização em runtime
>
> **Fase 4: Documentação**
>
> 1. ✅ Atualizar `ARCHITECTURE.md`
> 2. ✅ Atualizar `API.md`
> 3. ✅ Criar guias de uso para designers

</details>

---

## ✅ Conclusão

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Resumo Final</b></summary>

> **Resposta à Pergunta Original:**
>
> ❌ **O `CharacterSheetDataAsset` atual NÃO deve ser usado para NPCs ou Monsters.**
>
> **Razões:**
>
> 1. **Violação de SRP:** Uma classe fazendo três coisas diferentes (players, NPCs, monsters)
> 2. **Estruturas diferentes:** NPCs e Monsters têm necessidades diferentes de players
> 3. **Editor confuso:** Designers veriam campos irrelevantes
> 4. **Manutenção difícil:** Mudanças em players poderiam quebrar NPCs/monsters
>
> **Solução Recomendada:**
>
> ✅ **Criar 3 Data Assets separados:**
>
> - `UCharacterSheetDataAsset` (existente) - Players
> - `UNPCDataAsset` (novo) - NPCs
> - `UMonsterDataAsset` (novo) - Monsters
>
> **Benefícios:**
>
> - ✅ Segue Clean Code (SRP, Interface Segregation)
> - ✅ Segue arquitetura do projeto (Data-Driven, Modular)
> - ✅ Editor-friendly (campos relevantes apenas)
> - ✅ Manutenção fácil (mudanças isoladas)
> - ✅ Extensível (fácil adicionar campos específicos)
> - ✅ Fiel a D&D 5e (estrutura oficial)
>
> **Próximos Passos:**
>
> 1. Implementar `UNPCDataAsset` (Fase 1)
> 2. Implementar `UMonsterDataAsset` (Fase 2)
> 3. Integrar com Components (Fase 3)
> 4. Documentar (Fase 4)

</details>

---

## 🔄 Análise: Herança vs Composição

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Decisão Arquitetural: Composição sobre Herança</b></summary>

> **Pergunta:** Seria inteligente e viável criar uma hierarquia de herança com polimorfismo para as 3 classes (Players, NPCs, Monsters)?
>
> **Resposta:** ❌ **NÃO** - Preferir **Composição sobre Herança** (Clean Code Principle).
>
> **Análise Detalhada:**
>
> ### O que as 3 classes têm em comum
>
> **Campos compartilhados:**
> - Nome (`CharacterName` / `MonsterName`)
> - Descrição (`CharacterDescription` / `MonsterDescription`)
> - Ability Scores (`AbilityScores` - TMap<FName, int32>)
> - Raça/Sub-raça (`SelectedRace`, `SelectedSubrace` - Players e NPCs)
> - Validação no editor (`PostEditChangeProperty`)
> - Funções GetOptions (Players e NPCs)
>
> **Comportamento compartilhado:**
> - Validação no editor
> - Leitura de Data Tables
> - Cálculo de ability modifiers
> - Helpers comuns (`CharacterSheetHelpers`)
>
> ### Por que NÃO usar Herança
>
> **1. Violação de Interface Segregation Principle (ISP)**
>
> - Monsters não usam `SelectedRace`/`SelectedSubrace` da mesma forma que Players/NPCs
> - Monsters não usam classes, backgrounds, feats
> - Se criarmos classe base, Monsters herdaria campos que não usa
> - Isso viola ISP: "Clients should not be forced to depend on interfaces they don't use"
>
> **2. Falta de Comportamento Polimórfico Real**
>
> - Herança faz sentido quando há métodos virtuais que são sobrescritos
> - As 3 classes não compartilham métodos virtuais comuns que precisam ser sobrescritos
> - Cada uma tem validações e cálculos completamente diferentes
> - Não há necessidade de polimorfismo em runtime
>
> **3. Acoplamento Alto**
>
> - Mudanças na classe base afetariam todas as classes derivadas
> - Se adicionarmos um campo na base, todas as classes seriam afetadas
> - Dificulta manutenção e evolução independente
>
> **4. Complexidade Desnecessária**
>
> - Herança adiciona complexidade sem benefício real
> - Unreal Engine funciona melhor com composição para UDataAsset
> - Serialização no editor pode ser complicada com herança
>
> **5. Princípio Clean Code: "Prefer Composition Over Inheritance"**
>
> - Robert C. Martin (Uncle Bob) recomenda composição sobre herança
> - Herança deve ser usada apenas quando há relacionamento "é um" (is-a) claro e universal
> - No nosso caso, o relacionamento é parcial (NPC é um Character? Sim. Monster é um Character? Depende)
>
> ### Por que usar Composição
>
> **1. Interface Segregation Principle (ISP)**
>
> - Cada classe só tem o que precisa
> - Monsters não precisa de RaceInfo
> - Players e NPCs podem usar RaceInfo quando necessário
> - Cada classe tem interface limpa e específica
>
> **2. Baixo Acoplamento**
>
> - Mudanças em structs comuns não afetam classes diretamente
> - Cada classe pode evoluir independentemente
> - Fácil adicionar novos campos específicos sem afetar outros
>
> **3. Flexibilidade**
>
> - Monsters não precisa de RaceInfo (pode ter ou não)
> - Players precisa de Point Buy (NPCs não)
> - Cada tipo tem apenas o que precisa
>
> **4. Unreal Engine Friendly**
>
> - Composição funciona perfeitamente com UDataAsset
> - Serialização no editor funciona bem
> - Estrutura clara e organizada
>
> **5. Testabilidade**
>
> - Cada classe pode ser testada isoladamente
> - Structs comuns podem ser testadas separadamente
> - Sem dependências complexas de herança
>
> ### Estrutura Recomendada: Composição
>
> **Structs Comuns (Utils/CommonStructs.h):**
>
> - `FBaseCharacterInfo` - Nome, descrição, ability scores
> - `FRaceInfo` - Raça e sub-raça (opcional, usado por Players e NPCs)
>
> **Classes Independentes:**
>
> - `UCharacterSheetDataAsset` - Usa `FBaseCharacterInfo` + `FRaceInfo` + campos específicos de Player
> - `UNPCDataAsset` - Usa `FBaseCharacterInfo` + `FRaceInfo` (opcional) + campos específicos de NPC
> - `UMonsterDataAsset` - Usa apenas `FBaseCharacterInfo` + campos específicos de Monster
>
> **Vantagens:**
>
> - ✅ Cada classe tem apenas o que precisa (ISP)
> - ✅ Baixo acoplamento (mudanças isoladas)
> - ✅ Alta flexibilidade (fácil adicionar campos)
> - ✅ Unreal Engine friendly (serialização funciona bem)
> - ✅ Testabilidade (classes independentes)
> - ✅ Segue Clean Code (Composition Over Inheritance)
>
> **Desvantagens:**
>
> - ⚠️ Pequena duplicação de structs (aceitável e preferível)
>
> ### Como Implementar (Conceitual)
>
> **Fase 1: Criar Structs Comuns**
>
> 1. Criar `Utils/CommonStructs.h` com:
>    - `FBaseCharacterInfo` (nome, descrição, ability scores)
>    - `FRaceInfo` (raça, sub-raça)
>
> **Fase 2: Refatorar Classes Existentes**
>
> 1. `UCharacterSheetDataAsset` - Adicionar `FBaseCharacterInfo` e `FRaceInfo` como propriedades
> 2. `UNPCDataAsset` - Usar `FBaseCharacterInfo` e `FRaceInfo` (opcional)
> 3. `UMonsterDataAsset` - Usar apenas `FBaseCharacterInfo`
>
> **Fase 3: Atualizar Helpers**
>
> 1. Helpers existentes (`CharacterSheetHelpers`) continuam funcionando
> 2. Helpers podem receber structs como parâmetros
> 3. Sem necessidade de mudanças grandes
>
> **Fase 4: Atualizar Validators/Updaters**
>
> 1. Validators/Updaters podem acessar structs através das classes
> 2. Lógica específica de cada tipo permanece isolada
> 3. Sem necessidade de polimorfismo
>
> ### Conclusão Final
>
> **Decisão:** Usar **Composição com Structs Comuns**, não herança.
>
> **Justificativa:**
>
> - ✅ Segue Clean Code (Prefer Composition Over Inheritance)
> - ✅ Respeita SOLID (especialmente ISP)
> - ✅ Baixo acoplamento e alta flexibilidade
> - ✅ Unreal Engine friendly
> - ✅ Manutenção e evolução independente
> - ✅ Testabilidade isolada
>
> **Quando usar Herança:**
>
> - Quando há relacionamento "é um" claro e universal
> - Quando há comportamento polimórfico real (métodos virtuais)
> - Quando as classes derivadas compartilham maioria dos campos e comportamentos
> - Quando você precisa de polimorfismo em runtime
>
> **Quando NÃO usar Herança:**
>
> - Apenas para evitar duplicação de código (use composição)
> - Quando classes são muito diferentes (como no nosso caso)
> - Quando algumas classes não usam campos da base (viola ISP)
> - Quando trabalhando com UDataAsset no Unreal (composição funciona melhor)

</details>

---

## 📚 Referências

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔗 Fontes e Referências</b></summary>

> - **D&D 5e Player's Handbook** - Estrutura de fichas de players
> - **D&D 5e Monster Manual** - Estrutura de stat blocks de monsters
> - **D&D 5e Dungeon Master's Guide** - NPCs e stat blocks simplificados
> - **Unreal Engine 5.7 Documentation** - Data Assets e Data Tables
> - **Clean Code (Robert C. Martin)** - Princípios de design
> - **ARCHITECTURE.md** - Arquitetura do projeto MyProject2
> - **clean-code-mandatory.mdc** - Regras de Clean Code do projeto

</details>

---

**Data de Criação:** 2024-12-25
**Última Atualização:** 2024-12-25
**Autor:** Análise de Arquitetura - MyProject2
**Versão:** 1.1

**Changelog:**
- v1.1: Adicionada análise detalhada sobre Herança vs Composição
- v1.0: Análise inicial de arquitetura para NPCs e Monsters

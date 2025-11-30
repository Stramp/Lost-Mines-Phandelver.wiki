# ⚡ Otimização de Performance para Data Tables Grandes

## 📊 Contexto

Este documento documenta a necessidade de refatoração das funções que processam Data Tables antes da implementação de tabelas grandes (Magias ~300 entradas, Itens ~100 entradas).

**Data da Análise:** 2024-12-XX
**Status:** 🔴 Pendente - Deve ser implementado antes de adicionar tabelas grandes

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Resumo Executivo</b></summary>

> **Problema Identificado:**
> Funções em `CharacterSheetHelpers.cpp` e `CalculationHelpers.cpp` usam algoritmos O(n²) que funcionam bem para tabelas pequenas (9 raças, 12 classes) mas serão lentas com tabelas grandes (300 magias, 100 itens).
>
> **Impacto Estimado:**
> - Tabelas pequenas (atual): <1ms - impacto desprezível
> - Tabelas grandes (300 entradas): ~90.000 operações - impacto significativo (pode levar 10-50ms+)
>
> **Solução:**
> Refatorar para usar `TMap` indexado e `TSet` em vez de `TArray` + loops com `FindRow()`, `AddUnique()`, `Contains()`.
>
> **Prioridade:** 🟡 Média-Alta - Implementar antes de adicionar tabelas de Magias e Itens

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔴 Problemas Críticos Identificados</b></summary>

> ### 1. `GetRowNames()` Chamado Repetidamente
>
> **Localização:** `Source/MyProject2/Utils/CharacterSheetHelpers.cpp` (15+ chamadas)
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: GetRowNames() é O(n) e é chamado múltiplas vezes
> TArray<FName> RowNames = RaceDataTable->GetRowNames();
> for (const FName &RowName : RowNames)
> {
>     if (FRaceDataRow *Row = RaceDataTable->FindRow<FRaceDataRow>(RowName, TEXT("GetAllRaceNames")))
>     {
>         // processamento...
>     }
> }
> ```
>
> **Complexidade:** O(n²) - Para cada row, faz FindRow que é O(n)
>
> **Impacto:**
> - 9 raças: ~81 operações (desprezível)
> - 300 magias: ~90.000 operações (significativo)
>
> **Solução:** Cachear `GetRowNames()` e usar `TMap<FName, Row*>` indexado
>
> ---
>
> ### 2. `FindRow()` em Loops
>
> **Localização:** `CharacterSheetHelpers.cpp` linhas 30, 46, 73, 102, 123, 169, 206, 322, 354
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: FindRow() é O(n) dentro de loop O(n) = O(n²)
> for (const FName &RowName : RowNames)
> {
>     if (FRaceDataRow *Row = RaceDataTable->FindRow<FRaceDataRow>(RowName, TEXT("GetAllRaceNames")))
>     {
>         // processamento...
>     }
> }
> ```
>
> **Complexidade:** O(n²) - FindRow faz busca linear em cada iteração
>
> **Impacto:**
> - 9 raças: ~81 operações
> - 300 magias: ~90.000 operações
>
> **Solução:** Criar `TMap<FName, FRaceDataRow*>` indexado uma vez, depois acessos O(1)
>
> ---
>
> ### 3. `AddUnique()` em Loops
>
> **Localização:** `CalculationHelpers.cpp` linhas 196, 229, 238, 247, 256, 274, 287, 312, 327, 344, 355
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: AddUnique() é O(n) dentro de loop O(n) = O(n²)
> for (const FClassFeature &Feature : Features)
> {
>     AvailableFeatures.AddUnique(Feature.FeatureName);
> }
> ```
>
> **Complexidade:** O(n²) - AddUnique verifica duplicatas linearmente
>
> **Impacto:**
> - Poucas features: ~100 operações (desprezível)
> - Muitas features: ~10.000+ operações (significativo)
>
> **Solução:** Usar `TSet<FName>` que tem Add() O(1) e depois converter para `TArray` se necessário
>
> ---
>
> ### 4. `Contains()` em Loops
>
> **Localização:** `CharacterSheetHelpers.cpp` linhas 51, 575, 581
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: Contains() é O(n) dentro de loop O(n) = O(n²)
> for (const FName &Language : AllLanguages)
> {
>     if (AutomaticLanguages.Contains(Language))
>     {
>         continue;
>     }
> }
> ```
>
> **Complexidade:** O(n²) - Contains faz busca linear em cada iteração
>
> **Impacto:**
> - Poucos idiomas: ~100 operações
> - Muitos idiomas: ~10.000+ operações
>
> **Solução:** Usar `TSet<FName>` para Contains() O(1)

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🟡 Problemas Médios Identificados</b></summary>

> ### 5. Concatenação de `FString` sem `Reserve()`
>
> **Localização:** `FormattingHelpers.cpp` linhas 15, 25, 43
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: Múltiplas realocações de memória
> FString ProficienciesList;
> for (int32 i = 0; i < Proficiencies.Num(); ++i)
> {
>     ProficienciesList += Proficiencies[i].ToString(); // Realoca a cada concatenação
> }
> ```
>
> **Impacto:** Médio - Realocações desnecessárias, mas não crítico
>
> **Solução:** Usar `Reserve()` antes do loop ou `FString::Printf()` com tamanho estimado
>
> ---
>
> ### 6. `Empty()` sem `Reserve()` antes de Repopular
>
> **Localização:** `CharacterSheetDataAssetUpdaters.cpp` linhas 150-152
>
> **Problema:**
> ```cpp
> // ❌ PROBLEMA: Realocações desnecessárias ao repopular
> Asset->AvailableFeatures.Empty();
> Asset->Proficiencies.Empty();
> Asset->Languages.Empty();
> // Depois repopula sem Reserve()
> ```
>
> **Impacto:** Baixo-Médio - Realocações, mas não crítico
>
> **Solução:** Adicionar `Reserve(EstimatedSize)` antes de repopular

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>✅ Soluções Recomendadas</b></summary>

> ### Solução 1: Cachear `GetRowNames()` e Indexar com `TMap`
>
> **Antes:**
> ```cpp
> // ❌ O(n²) - FindRow em loop
> TArray<FName> RowNames = RaceDataTable->GetRowNames();
> for (const FName &RowName : RowNames)
> {
>     if (FRaceDataRow *Row = RaceDataTable->FindRow<FRaceDataRow>(RowName, TEXT("GetAllRaceNames")))
>     {
>         // processamento...
>     }
> }
> ```
>
> **Depois:**
> ```cpp
> // ✅ O(n) - Indexa uma vez, depois acessos O(1)
> TArray<FName> RowNames = RaceDataTable->GetRowNames();
> TMap<FName, FRaceDataRow*> RowMap;
> RowMap.Reserve(RowNames.Num());
>
> // Indexa todas as rows uma vez
> for (const FName &RowName : RowNames)
> {
>     if (FRaceDataRow *Row = RaceDataTable->FindRow<FRaceDataRow>(RowName, TEXT("GetAllRaceNames")))
>     {
>         RowMap.Add(RowName, Row);
>     }
> }
>
> // Agora acessos são O(1)
> for (const auto &Pair : RowMap)
> {
>     FRaceDataRow *Row = Pair.Value;
>     // processamento...
> }
> ```
>
> **Melhoria:** O(n²) → O(n) - **Redução de 90.000 para 300 operações (300x mais rápido)**
>
> ---
>
> ### Solução 2: Usar `TSet` em vez de `TArray` + `AddUnique()`
>
> **Antes:**
> ```cpp
> // ❌ O(n²) - AddUnique verifica duplicatas linearmente
> TArray<FName> AvailableFeatures;
> for (const FClassFeature &Feature : Features)
> {
>     AvailableFeatures.AddUnique(Feature.FeatureName);
> }
> ```
>
> **Depois:**
> ```cpp
> // ✅ O(n) - TSet tem Add() O(1)
> TSet<FName> AvailableFeaturesSet;
> AvailableFeaturesSet.Reserve(Features.Num());
>
> for (const FClassFeature &Feature : Features)
> {
>     AvailableFeaturesSet.Add(Feature.FeatureName); // O(1)
> }
>
> // Converter para TArray se necessário (O(n))
> TArray<FName> AvailableFeatures = AvailableFeaturesSet.Array();
> ```
>
> **Melhoria:** O(n²) → O(n) - **Redução significativa em loops grandes**
>
> ---
>
> ### Solução 3: Usar `TSet` para `Contains()` em Loops
>
> **Antes:**
> ```cpp
> // ❌ O(n²) - Contains() é O(n) em loop O(n)
> TArray<FName> AutomaticLanguages = GetAutomaticLanguages(...);
> for (const FName &Language : AllLanguages)
> {
>     if (AutomaticLanguages.Contains(Language)) // O(n)
>     {
>         continue;
>     }
> }
> ```
>
> **Depois:**
> ```cpp
> // ✅ O(n) - TSet tem Contains() O(1)
> TSet<FName> AutomaticLanguagesSet(GetAutomaticLanguages(...));
> for (const FName &Language : AllLanguages)
> {
>     if (AutomaticLanguagesSet.Contains(Language)) // O(1)
>     {
>         continue;
>     }
> }
> ```
>
> **Melhoria:** O(n²) → O(n) - **Redução significativa em loops grandes**
>
> ---
>
> ### Solução 4: `Reserve()` em `FString` Concatenações
>
> **Antes:**
> ```cpp
> // ❌ Múltiplas realocações
> FString ProficienciesList;
> for (int32 i = 0; i < Proficiencies.Num(); ++i)
> {
>     ProficienciesList += Proficiencies[i].ToString();
> }
> ```
>
> **Depois:**
> ```cpp
> // ✅ Reserve() previne realocações
> FString ProficienciesList;
> int32 EstimatedSize = 0;
> for (const FName &Prof : Proficiencies)
> {
>     EstimatedSize += Prof.ToString().Len() + 2; // +2 para ", "
> }
> ProficienciesList.Reserve(EstimatedSize);
>
> for (int32 i = 0; i < Proficiencies.Num(); ++i)
> {
>     ProficienciesList += Proficiencies[i].ToString();
>     if (i < Proficiencies.Num() - 1)
>     {
>         ProficienciesList += TEXT(", ");
>     }
> }
> ```
>
> **Melhoria:** Reduz realocações de memória significativamente

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📚 Referências e Fontes</b></summary>

> ### Complexidade Algorítmica
>
> **Big O Notation:**
> - **O(1):** Acesso constante (TMap lookup, TSet Contains)
> - **O(n):** Linear (iterar array uma vez)
> - **O(n²):** Quadrático (loop dentro de loop, ou operação O(n) dentro de loop O(n))
>
> **Fonte:** [Big O Cheat Sheet](https://www.bigocheatsheet.com/)
>
> ---
>
> ### Unreal Engine Containers
>
> **TArray:**
> - `Add()`: O(1) amortizado
> - `AddUnique()`: O(n) - verifica duplicatas linearmente
> - `Contains()`: O(n) - busca linear
> - `Find()`: O(n) - busca linear
>
> **TSet:**
> - `Add()`: O(1) amortizado
> - `Contains()`: O(1) - hash-based
> - `Remove()`: O(1) amortizado
>
> **TMap:**
> - `Add()`: O(1) amortizado
> - `Find()`: O(1) - hash-based lookup
> - `Contains()`: O(1) - hash-based
>
> **Fonte:** [Unreal Engine Documentation - Containers](https://docs.unrealengine.com/5.3/en-US/containers-in-unreal-engine/)
>
> ---
>
> ### Performance Guidelines
>
> **Unreal Engine Performance Guidelines:**
> - Use `TMap`/`TSet` para lookups frequentes
> - Use `Reserve()` quando tamanho é conhecido
> - Evite `FindRow()` em loops - cache resultados
> - Prefira `TSet` sobre `TArray` + `AddUnique()`
>
> **Fonte:** [Unreal Engine Performance Guidelines](https://docs.unrealengine.com/5.3/en-US/performance-guidelines-for-unreal-engine/)
>
> ---
>
> ### Análise Realizada
>
> **Arquivos Analisados:**
> - `Source/MyProject2/Utils/CharacterSheetHelpers.cpp`
> - `Source/MyProject2/Utils/CalculationHelpers.cpp`
> - `Source/MyProject2/Utils/FormattingHelpers.cpp`
> - `Source/MyProject2/Characters/Data/Updaters/CharacterSheetDataAssetUpdaters.cpp`
>
> **Método:** Grep + análise manual de complexidade algorítmica
>
> **Data:** 2024-12-XX

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Plano de Implementação</b></summary>

> ### Fase 1: Preparação (Antes de Implementar Tabelas Grandes)
>
> 1. **Criar Helper Otimizado para Data Tables**
>    - Criar `DataTableHelpers::BuildRowMap<T>()` que retorna `TMap<FName, T*>`
>    - Usar em todas as funções que iteram Data Tables
>
> 2. **Refatorar `CharacterSheetHelpers.cpp`**
>    - Substituir `FindRow()` em loops por `TMap` indexado
>    - Substituir `Contains()` em loops por `TSet`
>    - Cachear `GetRowNames()` quando usado múltiplas vezes
>
> 3. **Refatorar `CalculationHelpers.cpp`**
>    - Substituir `AddUnique()` por `TSet` + `Array()`
>    - Adicionar `Reserve()` onde apropriado
>
> 4. **Refatorar `FormattingHelpers.cpp`**
>    - Adicionar `Reserve()` em concatenações de `FString`
>
> ---
>
> ### Fase 2: Testes
>
> 1. **Testes de Performance**
>    - Medir tempo antes/depois com tabelas grandes (300 entradas)
>    - Verificar que resultados são idênticos
>
> 2. **Testes Funcionais**
>    - Garantir que todas as funções continuam funcionando
>    - Testar com tabelas pequenas e grandes
>
> ---
>
> ### Fase 3: Implementação de Tabelas Grandes
>
> 1. **Tabela de Magias (~300 entradas)**
>    - Implementar usando helpers otimizados
>    - Validar performance
>
> 2. **Tabela de Itens (~100 entradas)**
>    - Implementar usando helpers otimizados
>    - Validar performance

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Impacto Estimado</b></summary>

> ### Comparação de Performance
>
> | Tabela | Tamanho | Operações O(n²) | Tempo Estimado (Antes) | Operações O(n) | Tempo Estimado (Depois) | Melhoria |
> |--------|---------|-----------------|------------------------|----------------|-------------------------|----------|
> | Raças | 9 | ~81 | <0.1ms | ~9 | <0.1ms | Desprezível |
> | Classes | 12 | ~144 | <0.1ms | ~12 | <0.1ms | Desprezível |
> | Backgrounds | 13 | ~169 | <0.1ms | ~13 | <0.1ms | Desprezível |
> | **Magias** | **300** | **~90.000** | **10-50ms** | **~300** | **<1ms** | **300x mais rápido** |
> | **Itens** | **100** | **~10.000** | **1-5ms** | **~100** | **<0.5ms** | **100x mais rápido** |
>
> **Nota:** Tempos estimados baseados em operações típicas. Medições reais podem variar.

</details>

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>✅ Checklist de Implementação</b></summary>

> Antes de implementar tabelas grandes (Magias, Itens):
>
> - [ ] Criar `DataTableHelpers::BuildRowMap<T>()` helper otimizado
> - [ ] Refatorar `GetAllRaceNames()` para usar `TMap` indexado
> - [ ] Refatorar `GetAllClassNames()` para usar `TMap` indexado
> - [ ] Refatorar `GetAllBackgroundNames()` para usar `TMap` indexado
> - [ ] Refatorar `CalculateAvailableFeatures()` para usar `TSet` em vez de `AddUnique()`
> - [ ] Refatorar `CalculateProficiencies()` para usar `TSet` em vez de `AddUnique()`
> - [ ] Refatorar `CalculateLanguages()` para usar `TSet` para `Contains()`
> - [ ] Adicionar `Reserve()` em `FormatProficienciesList()`
> - [ ] Adicionar `Reserve()` em `FormatAbilityScores()`
> - [ ] Adicionar `Reserve()` em `UpdateCalculatedFields()` antes de repopular arrays
> - [ ] Testar performance com tabelas grandes (300 entradas)
> - [ ] Validar que resultados são idênticos aos anteriores

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>💡 Notas Adicionais</b></summary>

> ### Quando Implementar
>
> **Implementar ANTES de:**
> - Adicionar tabela de Magias (~300 entradas)
> - Adicionar tabela de Itens (~100 entradas)
> - Qualquer outra tabela com >50 entradas
>
> **Pode adiar se:**
> - Apenas trabalhando com tabelas pequenas (raças, classes, backgrounds)
> - Performance atual é aceitável
>
> ---
>
> ### Trade-offs
>
> **Vantagens:**
> - Performance 100-300x melhor em tabelas grandes
> - Escalável para futuras expansões
> - Código mais eficiente
>
> **Desvantagens:**
> - Requer refatoração de código existente
> - Pode adicionar complexidade inicial (mas melhora manutenibilidade)
> - Requer testes para garantir compatibilidade
>
> ---
>
> ### Considerações de Design
>
> **Princípio:** "Otimizar antes de precisar" vs "Otimizar quando necessário"
>
> Neste caso, como sabemos que tabelas grandes virão (magias, itens), é melhor otimizar ANTES para evitar:
> - Refatoração urgente quando performance se tornar problema
> - Bugs introduzidos por refatoração sob pressão
> - Experiência ruim do usuário (lag no editor)

</details>

---

**Última Atualização:** 2024-12-XX
**Próxima Revisão:** Quando implementar tabelas de Magias/Itens

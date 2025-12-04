# Ciclo 3.5: AC Base MVP (TDD)

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ✅ Completo  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** Sys: Character, P0: Critical

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar cálculo de AC base seguindo TDD.
>
> **Critério de Sucesso:** AC calcula corretamente (10 + DEX) e com armaduras.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 8h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 3.3 (Ability Modifiers MVP) ✅
> - Ciclo 2.6 (Data Table de Itens Básicos) ✅

>___
</details>

---

## 🎯 MVP: AC Base Funcional (TDD)

### Fase 1: Red (Teste que Falha)

- [x] **3.5.1** Escrever testes de AC base (Red) (2h) ✅
  - ✅ Criar CalculationHelpersTests.cpp
  - ✅ Escrever teste para AC base (10 + DEX modifier)
  - ✅ Escrever teste para AC com armadura leve
  - ✅ Escrever teste para AC com escudo
  - ✅ Verificar que testes falham (Red)

### Fase 2: Green (Implementação Mínima)

- [x] **3.5.2** Implementar cálculo de AC (Green) (2h) ✅
  - ✅ Criar CalculationHelpers::CalculateAC()
  - ✅ Implementar AC base (10 + DEX)
  - ✅ Fazer testes passarem
  - ✅ Verificar que testes passam (Green)

### Fase 3: Refactor (Melhorar com Segurança)

- [x] **3.5.3** Refatorar com testes garantindo (2h) ✅
  - ✅ Melhorar implementação
  - ✅ Adicionar suporte para armaduras (Light, Medium, Heavy)
  - ✅ Adicionar suporte para escudo
  - ✅ Verificar que testes ainda passam (Refactor)

### Fase 4: Expansão (Diferentes Armaduras)

- [x] **3.5.4** Testar com diferentes armaduras (2h) ✅
  - ✅ Testar armaduras leves
  - ✅ Testar armaduras médias
  - ✅ Testar armaduras pesadas
  - ✅ Validar implementação

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [x] Código implementado e testado ✅
- [x] Testes passando (Red → Green → Refactor) ✅
- [x] Documentação GDD/TDD atualizada (se aplicável) ✅
- [x] CHANGELOG.md atualizado (se mudança significativa) ✅

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Cálculo de AC](ac-calculation) - Regras de cálculo de AC
- [API: CalculationHelpers](calculation-helpers) - Funções de cálculo

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Testes de AC base escritos (Red) ✅
- [x] Cálculo de AC implementado (Green) ✅
- [x] Função refatorada (Refactor) ✅
- [x] Diferentes armaduras testadas ✅
- [x] Documentação atualizada (Definition of Done) ✅

**Validação:** 
- AC base deve ser 10 + DEX modifier
- AC com armadura leve deve usar regras D&D 5e
- AC com escudo deve adicionar +2
- Todas as regras D&D 5e devem ser implementadas

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Suporte para armaduras mágicas
- **Expansão 2:** Suporte para escudos mágicos
- **Expansão 3:** Cálculo de AC com múltiplas fontes de bônus

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.6:** HP/MaxHP MVP (TDD)
- **Ciclo 8.2:** Sistema de Cálculo de AC Completo (Fase 2)

---

---

## 🧪 Testes Automatizados

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Localização e Cobertura</b></summary>

> **Localização:** `Source/MyProject2/Tests/Task_3.5_ACBaseMVP/ACTests.cpp`
>
> **Categoria de Teste:** `MyProject2.AC`
>
> **Total de Testes:** 13 testes automatizados (todos passando - 100%)
>
> **Cobertura:**
> - ✅ AC base sem armadura (DEX +2, 0, -2)
> - ✅ AC com armaduras leves (Leather Armor)
> - ✅ AC com armaduras médias (Scale Mail, com e sem limite de DEX)
> - ✅ AC com armaduras pesadas (Chain Mail)
> - ✅ AC com escudo (+2)
> - ✅ AC com combinações (armadura + escudo)
> - ✅ Fallbacks (tipo desconhecido, ArmorACValue = 0)

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>✅ O Que os Testes Garantem</b></summary>

> Os testes garantem que `CalculationHelpers::CalculateAC()` implementa corretamente as regras D&D 5e:
>
> 1. **AC Base:** 10 + DEX modifier (sem armadura)
> 2. **Light Armor:** ACValue + DEX modifier (sem limite)
> 3. **Medium Armor:** ACValue + min(DEX modifier, +2)
> 4. **Heavy Armor:** ACValue (sem DEX modifier)
> 5. **Shield:** +2 AC (adiciona ao AC calculado)
> 6. **Fallbacks:** Tipo desconhecido ou ArmorACValue = 0 usa AC base
>
> **Valores Esperados:** Todos os testes usam valores hardcoded conhecidos (sem lógica interna), seguindo TDD guide.

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Como Funcionam</b></summary>

> **Abordagem Data-Driven:**
> - Testes carregam `ItemDataTable` real do Content (`/Game/Data/DataTable/ItemDataTable`)
> - Buscam itens pelo ID usando `DataTableHelpers::FindItemRow()`
> - Usam `ACValue` e `ArmorType` da Data Table
> - Fallback para valores conhecidos se item não for encontrado
>
> **Estrutura dos Testes:**
> - `BeforeEach`: Carrega `ItemDataTable` real
> - `Describe("Issue-3.5/ CalculateAC")`: Agrupa todos os testes de AC
> - `It(...)`: Cada teste cobre um cenário específico
> - Valores esperados são hardcoded (ex: `ExpectedAC = 14` para Leather Armor + DEX +3)
>
> **Exemplo de Teste:**
> ```cpp
> It("deve calcular AC com armadura leve usando dados da Data Table (Leather Armor)",
>    [this]()
>    {
>        // Arrange: Busca Leather Armor na Data Table pelo ID
>        FItemDataRow* LeatherArmor = 
>            DataTableHelpers::FindItemRow(TEXT("ITM_ARM_LeatherArmor"), RealItemDataTable);
>        
>        int32 ArmorACValue = 11; // Fallback
>        FName ArmorType = TEXT("Light");
>        if (LeatherArmor && LeatherArmor->ACValue > 0)
>        {
>            ArmorACValue = LeatherArmor->ACValue;
>            ArmorType = LeatherArmor->ArmorType;
>        }
>        
>        int32 DexterityModifier = 3;
>        int32 ExpectedAC = 14; // Valor hardcoded: 11 + 3 = 14
>        
>        // Act
>        int32 Result = CalculationHelpers::CalculateAC(DexterityModifier, ArmorACValue, ArmorType);
>        
>        // Assert
>        TestEqual("AC com armadura leve deve ser 14 (11 + 3)", Result, ExpectedAC);
>    });
> ```

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>⚙️ Como Executar</b></summary>

> **Via PowerShell:**
> ```powershell
> .\scripts\tests\run_tests_with_categories.ps1
> ```
> Selecione a categoria `Issue-3.5` para executar apenas os testes de AC.
>
> **Via Unreal Editor:**
> - Abra o Editor
> - Vá em `Window > Developer Tools > Automation Tool`
> - Filtre por `MyProject2.AC`
> - Execute os testes

</details>

---

**Última atualização:** 2025-01-25 (Completo)


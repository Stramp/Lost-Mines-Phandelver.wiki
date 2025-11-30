# Erros Comuns - NUNCA REPETIR

## 📚 Referências de Documentação

**Sempre consultar estas referências ao evitar erros comuns:**

### Clean Code
- `.cursor/rules/clean-code-mandatory.mdc` - Regras obrigatórias de Clean Code
- **Princípios**: Funções pequenas, nomes descritivos, responsabilidade única, DRY
- **Separation of Concerns**: Separar lógica de negócio de lógica auxiliar

### C++ Design Patterns
- **Strategy Pattern**: Para algoritmos intercambiáveis
- **Factory Pattern**: Para criação de objetos
- **Observer Pattern**: Para eventos e notificações
- **RAII**: Gerenciamento automático de recursos
- **Guard Pattern**: Para garantir limpeza de recursos

### Unreal Engine 5.7
- `.cursor/rules/unreal-engine-cpp.mdc` - Convenções C++ para Unreal Engine
- `.cursor/rules/unreal-actors-components.mdc` - Padrões de Actors e Components
- **Component-Based Architecture**: Padrão nativo do Unreal Engine
- **UPROPERTY/UFUNCTION**: Macros para expor ao Blueprint

### Regras Relacionadas
- `.cursor/rules/clean-code-mandatory.mdc` - Clean Code obrigatório
- `.cursor/rules/execution-guard.mdc` - Proteção de integridade do projeto
- `.cursor/rules/project-architecture.mdc` - Arquitetura do projeto
- `memorias/erros-comuns-para-evitar.md` - Este arquivo

---

## 🚨 REGRA CRÍTICA: SEMPRE VERIFICAR ANTES DE CRIAR FUNÇÃO

**ANTES de escrever QUALQUER função, SEMPRE perguntar:**
1. Esta função pode ser reutilizada? → Helper
2. Esta função está no arquivo correto? → Motor não tem helpers
3. Esta função é pura? → Pode ser helper

---

## ❌ ERRO 1: Helper dentro de Motor

### Exemplo do Erro:

```cpp
// ❌ ERRADO - MulticlassMotor.cpp
FMulticlassProficienciesEntry ConvertProficienciesEntry(const FProficienciesEntry &SourceEntry)
{
    // ... código ...
}
```

### Por que está errado:
- Função pura e reutilizável
- Pode ser usada em outros contextos
- Motor deve ter apenas lógica de motor, não helpers

### ✅ CORRETO:

```cpp
// ✅ CORRETO - MulticlassHelpers.h
class MYPROJECT2_API FMulticlassHelpers
{
public:
    static FMulticlassProficienciesEntry ConvertProficienciesEntry(const FProficienciesEntry &SourceEntry);
};

// ✅ CORRETO - MulticlassHelpers.cpp
FMulticlassProficienciesEntry FMulticlassHelpers::ConvertProficienciesEntry(const FProficienciesEntry &SourceEntry)
{
    // ... código ...
}
```

### Regra:
**MOTOR NÃO TEM HELPERS. HELPERS NÃO TEM LÓGICA DE MOTOR.**

---

## ❌ ERRO 2: Helper dentro de Validator

### Exemplo do Erro:

```cpp
// ❌ ERRADO - PointBuyValidator.cpp
bool ValidateScore(int32 Score)
{
    return Score >= 8 && Score <= 15;
}
```

### Por que está errado:
- Função pura e reutilizável
- Pode ser usada em outros validators
- Validator deve apenas validar, não ter helpers

### ✅ CORRETO:

```cpp
// ✅ CORRETO - ValidationHelpers.h
namespace ValidationHelpers
{
    bool IsScoreInRange(int32 Score, int32 Min = 8, int32 Max = 15);
}
```

---

## ❌ ERRO 3: Helper dentro de Updater

### Exemplo do Erro:

```cpp
// ❌ ERRADO - CharacterSheetDataAssetUpdaters.cpp
int32 CalculateModifier(int32 Score)
{
    return (Score - 10) / 2;
}
```

### Por que está errado:
- Função pura e reutilizável
- Pode ser usada em vários lugares
- Updater deve apenas atualizar, não ter helpers

### ✅ CORRETO:

```cpp
// ✅ CORRETO - MathHelpers.h ou CharacterSheetHelpers.h
namespace CharacterSheetHelpers
{
    int32 CalculateAbilityModifier(int32 AbilityScore);
}
```

---

## 📋 Checklist Obrigatório Antes de Criar Função

**SEMPRE verificar nesta ordem:**

1. ✅ **Esta função pode ser reutilizada?**
   - Se SIM → Helper em `*Helpers.h/cpp` ou `Utils/`
   - Se NÃO → Pode ficar local (mas ainda verificar item 2)

2. ✅ **Esta função está no arquivo correto?**
   - Motor? → Só lógica de motor
   - Validator? → Só validação
   - Updater? → Só atualização
   - Helper? → Funções puras e reutilizáveis

3. ✅ **Esta função é pura (sem side effects)?**
   - Se SIM → Pode ser helper
   - Se NÃO → Verificar se precisa ser helper mesmo assim

4. ✅ **Esta função tem single responsibility?**
   - Se NÃO → Refatorar

5. ✅ **Esta função é testável isoladamente?**
   - Se NÃO → Refatorar para ser testável

---

## 🎯 Padrão de Organização

### Estrutura Correta:

```
Source/MyProject2/
├── CreateSheet/
│   ├── Multiclass/
│   │   ├── MulticlassMotor.h/cpp      ← Só lógica de motor
│   │   ├── MulticlassHelpers.h/cpp     ← Helpers reutilizáveis
│   │   └── MulticlassValidators.h/cpp  ← Validações
│   └── PointBuy/
│       ├── PointBuyMotor.h/cpp         ← Só lógica de motor
│       ├── PointBuyValidator.h/cpp     ← Só validação
│       └── PointBuyHelpers.h/cpp        ← Helpers reutilizáveis
├── Characters/Data/
│   ├── Updaters/
│   │   └── CharacterSheetDataAssetUpdaters.h/cpp  ← Só atualização
│   └── Helpers/
│       └── CharacterSheetHelpers.h/cpp  ← Helpers reutilizáveis
└── Utils/
    ├── ComponentHelpers.h/cpp
    ├── MathHelpers.h/cpp
    └── ValidationHelpers.h/cpp
```

### Regras de Localização:

- **Motor** (`*Motor.cpp`): Apenas lógica de motor/orquestração
- **Validator** (`*Validator.cpp`): Apenas validação
- **Updater** (`*Updater.cpp`): Apenas atualização
- **Helpers** (`*Helpers.cpp`): Funções puras e reutilizáveis
- **Utils** (`Utils/*.cpp`): Helpers genéricos compartilhados

---

## 🔄 Processo de Decisão

```
Nova função criada?
    ↓
Pode ser reutilizada?
    ├─ SIM → É função pura?
    │   ├─ SIM → Criar em *Helpers.h/cpp
    │   └─ NÃO → Verificar se pode ser parameterizada
    └─ NÃO → Está no arquivo correto?
        ├─ SIM → Pode ficar local
        └─ NÃO → Mover para arquivo correto
```

---

## ⚠️ Lembrete Final

**NUNCA criar função helper dentro de:**
- ❌ `*Motor.cpp`
- ❌ `*Validator.cpp`
- ❌ `*Updater.cpp`

**SEMPRE criar função helper em:**
- ✅ `*Helpers.h/cpp` correspondente
- ✅ `Utils/*.h/cpp` se for genérico

**MOTOR NÃO TEM HELPERS. HELPERS NÃO TEM LÓGICA DE MOTOR.**

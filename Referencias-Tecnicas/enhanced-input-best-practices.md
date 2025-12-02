# Enhanced Input System - Melhores Práticas da Indústria (Padrão AAA)

**Data:** 2024-12-01  
**Última Atualização:** 2024-12-01 (corrigido com base na documentação oficial da Epic Games)  
**Engine:** Unreal Engine 5.7  
**Objetivo:** Definir padrão definitivo e mais eficiente para implementação de Enhanced Input System em projetos AAA

> **⚠️ NOTA IMPORTANTE:** Este relatório foi atualizado com base na documentação oficial da Epic Games. A versão anterior continha informações incorretas sobre o uso de Modifiers no IMC. A documentação oficial confirma que **Modifiers (Swizzle Input Axis Values + Negate) são NECESSÁRIOS** para mapear teclas de teclado para um Input Action Vector2D.

---

## 📋 Sumário Executivo

Após pesquisa extensiva na documentação oficial da Epic Games e fontes da indústria, as melhores práticas para Enhanced Input System no Unreal Engine 5.7 em projetos AAA indicam:

1. **C++ com conversão manual** - Padrão AAA para conversão de espaço (não usar "To World Space")
2. **Modifiers necessários no IMC** - Para mapear teclas de teclado para Vector2D, é necessário usar Modifiers (Swizzle + Negate)
3. **Input Actions sem "To World Space"** - Evitar conversões duplas
4. **Helpers testáveis** - Código modular e testável (alinhado com Clean Code)

---

## 🎯 Conclusão Definitiva - Padrão AAA

### **Padrão Recomendado para Movimento Third Person (AAA)**

**Abordagem: C++ com Conversão Manual (PADRÃO AAA)**

- **Input Actions:**
  - `IA_Move`: Value Type = Vector2D (Axis2D)
  - `IA_Look`: Value Type = Vector2D (Axis2D)
  - **Sem modifiers** no Input Action (especialmente NÃO usar "To World Space")
  - **Trigger:** "Pressed" (para movimento contínuo)

- **Input Mapping Context:**
  - `IMC_Default`: Mapear W/A/S/D para `IA_Move` com Modifiers necessários
  - **W:** Modifier "Swizzle Input Axis Values" (Order: YXZ) → Y = +1.0
  - **S:** Modifiers "Swizzle Input Axis Values" (Order: YXZ) + "Negate" → Y = -1.0
  - **A:** Modifier "Negate" → X = -1.0
  - **D:** Sem modifiers → X = +1.0
  - **NÃO usar "To World Space"** - conversão manual no C++

- **Código C++:**
  - Conversão manual usando `ControlRotation`
  - Usar `GetForwardVector()` e `GetRightVector()` do `ControlRotation`
  - Helpers testáveis para cálculos de direção
  - `ETriggerEvent::Triggered` no binding

### **Por que esta abordagem é padrão AAA?**

1. ✅ **Controle Total:** Conversão manual no C++ oferece controle preciso
2. ✅ **Testável:** Helpers podem ser testados isoladamente
3. ✅ **Performance:** C++ nativo é mais performático
4. ✅ **Previsível:** Sem conversões duplas ou comportamentos inesperados
5. ✅ **Modular:** Código organizado e expansível
6. ✅ **Padrão da Indústria:** Projetos AAA usam C++ com conversão manual

---

## 🚫 O Que NÃO Fazer (Erros Comuns)

### ❌ **NÃO usar "To World Space" no Input Action para movimento**

**Por quê:**
- Causa conversão dupla (automática + manual no código)
- Comportamento imprevisível
- Dificulta testes
- Não é padrão AAA

**Confirmação das fontes:**
- "Evite aplicar Modifiers que realizam conversões que já são tratadas no código, como 'To World Space'"
- "Evite adicionar Modifiers como 'To World Space' diretamente nas Input Actions, pois isso pode resultar em conversões redundantes"

### ✅ **O que fazer:**

1. **Input Action simples:** Apenas Value Type = Vector2D, Trigger = "Pressed", **SEM "To World Space"**
2. **IMC com Modifiers necessários:** Para mapear teclas de teclado para Vector2D, use:
   - **Swizzle Input Axis Values** para mapear teclas para eixos X/Y
   - **Negate** para inverter valores quando necessário
3. **Código C++:** Conversão manual usando `ControlRotation` (não usar "To World Space" no Input Action)

---

## 📚 Referências e Fontes

### Documentação Oficial Epic Games

1. **Enhanced Input in Unreal Engine - Documentação Oficial**
   - URL: https://dev.epicgames.com/documentation/en-us/unreal-engine/enhanced-input-in-unreal-engine
   - Conteúdo: Conceitos fundamentais, Input Actions, Input Mapping Contexts, Modifiers, Triggers
   - Autoridade: Epic Games (oficial)

2. **Enhanced Input in Parrot for Unreal Engine**
   - URL: https://dev.epicgames.com/documentation/pt-br/unreal-engine/enhanced-input-in-parrot-for-unreal-engine
   - Conteúdo: Remapeamento de controles em tempo de execução, Player Mappable Input Configs
   - Autoridade: Epic Games (oficial)

3. **Input in Unreal Engine - Documentação Geral**
   - URL: https://dev.epicgames.com/documentation/en-us/unreal-engine/input-in-unreal-engine?application_version=5.7
   - Conteúdo: Visão geral do sistema de input, Enhanced Input System
   - Autoridade: Epic Games (oficial)

4. **Configure Character Movement with C++ in Unreal Engine**
   - URL: https://dev.epicgames.com/documentation/pt-br/unreal-engine/configure-character-movement-with-cplusplus-in-unreal-engine
   - Conteúdo: Implementação de movimento de personagem com C++
   - Autoridade: Epic Games (oficial)

### Artigos e Guias da Indústria

5. **Enhanced Input System - Outscal Blog**
   - URL: https://outscal.com/blog/enhanced-input-system-unreal-engine
   - Conteúdo: Melhores práticas, organização de IMCs, uso de contextos dinâmicos
   - Autoridade: Outscal (plataforma educacional de game dev)

6. **UE Enhanced Input System - In-Game Remapping (Medium)**
   - URL: https://medium.com/@xersendo/ue-enhanced-input-system-in-game-remapping-before-and-after-ue-5-3-03986abff066
   - Conteúdo: Remapeamento de controles em tempo de execução
   - Autoridade: Desenvolvedor independente (Medium)

7. **UE5 Enhanced Input C++ - CppScripts**
   - URL: https://cppscripts.com/ue5-enhanced-input-cpp
   - Conteúdo: Implementação C++, estruturação de código, depuração
   - Autoridade: CppScripts (recursos C++ para Unreal)

8. **Input Best Practices - Unreal Engine Forums**
   - URL: https://forums.unrealengine.com/t/input-best-practices-within-unreals-game-framework/2572311
   - Conteúdo: Discussão de melhores práticas na comunidade
   - Autoridade: Comunidade Unreal Engine

### Tutoriais em Vídeo (YouTube)

9. **How to Easily Use the NEW Enhanced Input Action System in Unreal Engine 5.1**
   - URL: https://www.youtube.com/watch?v=CYiHNbAIp4s
   - Conteúdo: Tutorial prático do Enhanced Input System
   - Autoridade: YouTube (tutorial popular)

10. **Unreal Engine 5 Enhanced Input Tutorial Masterclass for Beginners**
    - URL: https://www.youtube.com/live/RBCLAWMWyDw
    - Conteúdo: Masterclass completa sobre Enhanced Input
    - Autoridade: YouTube (tutorial extensivo)

---

## 🔍 Análise Detalhada das Práticas

### 1. Onde Adicionar Modifiers (Quando Necessários)

#### **Modifiers no Input Action:**
- **Quando usar:** Modifiers globais que se aplicam a todas as teclas
- **Exemplos:** Sensitivity global, Deadzone global
- **NÃO usar para:** Conversão de espaço (To World Space) - causa conversão dupla

#### **Modifiers no IMC (por tecla):**
- **Quando usar:** Modifiers específicos por tecla ou dispositivo
- **Exemplos:** 
  - **Swizzle Input Axis Values:** Necessário para mapear teclas de teclado (digitais) para eixos X/Y de um Vector2D
  - **Negate:** Para inverter valores quando necessário (S = Y negativo, A = X negativo)
  - **Deadzone:** Apenas para gamepad
- **NÃO usar para:** Conversão de espaço (To World Space) - fazer no código C++

#### **Por que Modifiers são necessários para teclado + Vector2D:**

**Problema:** Teclas de teclado são digitais (0 ou 1), mas um Input Action Vector2D precisa de valores para X e Y.

**Solução:** Usar Modifiers para mapear teclas para eixos:
- **W:** Swizzle (YXZ) mapeia a tecla para o eixo Y com valor +1.0
- **S:** Swizzle (YXZ) + Negate mapeia para o eixo Y com valor -1.0
- **A:** Negate mapeia para o eixo X com valor -1.0
- **D:** Sem modifiers, mapeia para o eixo X com valor +1.0

**Nota:** Mouse não precisa de Modifiers porque já fornece valores analógicos corretos para X e Y.

### 2. To World Space - Quando NÃO Usar

#### **NÃO usar para movimento third person:**
- ❌ Causa conversão dupla (automática + manual)
- ❌ Comportamento imprevisível
- ❌ Dificulta testes
- ❌ Não é padrão AAA

#### **Quando usar (casos raros):**
- Apenas se você NÃO fizer conversão manual no código
- Casos muito específicos onde conversão automática é necessária
- **Recomendação:** Evitar em projetos AAA

### 3. Implementação C++ vs Blueprint

#### **C++ (Padrão AAA - RECOMENDADO)**
- ✅ Melhor performance
- ✅ Mais controle
- ✅ Testável (helpers isolados)
- ✅ Modular
- ✅ Padrão da indústria

#### **Blueprint**
- ✅ Rápido para prototipagem
- ✅ Visual
- ❌ Menos performático
- ❌ Menos testável
- ❌ Não é padrão AAA

---

## 📊 Comparação de Abordagens

| Aspecto | To World Space (IA) | Swizzle + Negate (IMC) | Conversão Manual (C++) |
|---------|---------------------|------------------------|------------------------|
| **Controle** | Baixo | Médio | **Alto** ✅ |
| **Testabilidade** | Baixa | Média | **Alta** ✅ |
| **Modularidade** | Baixa | Média | **Alta** ✅ |
| **Performance** | Boa | Boa | **Ótima** ✅ |
| **Flexibilidade** | Baixa | Alta | **Muito Alta** ✅ |
| **Complexidade** | Baixa | Média | Alta |
| **Necessário para teclado?** | ❌ Não | **✅ Sim** | **✅ Sim** |
| **Alinhamento com Clean Code** | ❌ | ⚠️ | **✅** |
| **Padrão AAA** | ❌ | **✅ Sim (para teclado)** | **✅ Sim (para conversão)** |

**Conclusão:** 
- **To World Space:** NÃO usar (causa conversão dupla)
- **Swizzle + Negate:** NECESSÁRIO para mapear teclas de teclado para Vector2D
- **Conversão Manual (C++):** NECESSÁRIO para converter direções relativas à câmera

---

## ✅ Implementação Recomendada (Padrão AAA)

### **1. Input Actions:**

```
IA_Move:
- Value Type: Vector2D (Axis2D)
- Triggers: "Pressed" (para movimento contínuo)
- Modifiers: NENHUM (especialmente NÃO usar "To World Space")

IA_Look:
- Value Type: Vector2D (Axis2D)
- Triggers: "Pressed" (para rotação contínua)
- Modifiers: NENHUM
```

### **2. Input Mapping Context:**

```
IMC_Default:
- IA_Move:
  - W → Modifier: "Swizzle Input Axis Values" (Order: YXZ) → Y = +1.0
  - S → Modifiers: "Swizzle Input Axis Values" (Order: YXZ) + "Negate" → Y = -1.0
  - A → Modifier: "Negate" → X = -1.0
  - D → Sem modifiers → X = +1.0
- IA_Look:
  - Mouse X → Input X (sem modifiers - mouse já fornece valores corretos)
  - Mouse Y → Input Y (sem modifiers - mouse já fornece valores corretos)
```

**Nota importante:** Teclas de teclado são digitais (0 ou 1), então é necessário usar Modifiers para mapear para Vector2D. Mouse já fornece valores analógicos, então não precisa de Modifiers.

### **3. Código C++:**

```cpp
void AMyCharacter::Move(const FInputActionValue& Value)
{
    FVector2D MovementVector = Value.Get<FVector2D>();
    if (MovementVector.IsNearlyZero()) return;

    // Conversão manual usando ControlRotation (PADRÃO AAA)
    FRotator ControlRotation = GetControlRotation();
    FVector ForwardDirection = MovementHelpers::CalculateForwardDirection(ControlRotation);
    FVector RightDirection = MovementHelpers::CalculateRightDirection(ControlRotation);

    AddMovementInput(ForwardDirection, MovementVector.Y);
    AddMovementInput(RightDirection, MovementVector.X);
}
```

### **4. Binding no C++:**

```cpp
EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &AMyCharacter::Move);
EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &AMyCharacter::Look);
```

---

## 🎓 Lições Aprendidas

1. **C++ com conversão manual** é padrão AAA para movimento third person
2. **NÃO usar "To World Space"** no Input Action para movimento - causa conversão dupla
3. **Modifiers são necessários no IMC** para mapear teclas de teclado (digitais) para Vector2D
4. **Swizzle Input Axis Values** mapeia teclas para eixos X/Y (Order: YXZ para mapear para Y)
5. **Negate** inverte valores quando necessário (S = Y negativo, A = X negativo)
6. **Mouse não precisa de Modifiers** - já fornece valores analógicos corretos
7. **Helpers testáveis** são essenciais para código modular
8. **Trigger "Pressed"** no Input Action para movimento contínuo
9. **ETriggerEvent::Triggered** no código C++ funciona com qualquer trigger

---

## 📝 Checklist de Implementação

- [ ] Input Action `IA_Move`: Value Type = Vector2D, Trigger = "Pressed", **SEM "To World Space"**
- [ ] Input Action `IA_Look`: Value Type = Vector2D, Trigger = "Pressed", **SEM modifiers**
- [ ] IMC_Default: Mapeamento de teclas com Modifiers corretos:
  - [ ] W: Swizzle Input Axis Values (Order: YXZ)
  - [ ] S: Swizzle Input Axis Values (Order: YXZ) + Negate
  - [ ] A: Negate
  - [ ] D: Sem modifiers
- [ ] Código C++: Conversão manual usando `ControlRotation` (não usar "To World Space")
- [ ] Helpers testáveis para cálculos de direção
- [ ] Binding com `ETriggerEvent::Triggered`
- [ ] Testes unitários para helpers

---

## 🔗 Referências Rápidas

- **Documentação Oficial:** https://dev.epicgames.com/documentation/en-us/unreal-engine/enhanced-input-in-unreal-engine
- **Tutorial Popular:** https://www.youtube.com/watch?v=CYiHNbAIp4s
- **Masterclass:** https://www.youtube.com/live/RBCLAWMWyDw
- **Melhores Práticas:** https://outscal.com/blog/enhanced-input-system-unreal-engine

---

## ✅ Conclusão Final

**Padrão AAA confirmado (baseado na documentação oficial da Epic Games):**

1. ✅ **C++ com conversão manual** usando `ControlRotation` (não usar "To World Space")
2. ✅ **Input Actions sem "To World Space"** - evitar conversões duplas
3. ✅ **Modifiers necessários no IMC** para mapear teclas de teclado para Vector2D:
   - Swizzle Input Axis Values (Order: YXZ) para mapear para eixo Y
   - Negate para inverter valores quando necessário
4. ✅ **Helpers testáveis** para código modular
5. ✅ **Trigger "Pressed"** no Input Action
6. ✅ **ETriggerEvent::Triggered** no código C++

**Esta é a abordagem correta baseada na documentação oficial da Epic Games para Unreal Engine 5.7.**

**Referência oficial:** https://dev.epicgames.com/documentation/en-us/unreal-engine/enhanced-input-in-unreal-engine


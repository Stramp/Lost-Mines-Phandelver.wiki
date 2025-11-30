# Ciclo 1.9: Sistema de Física MVP

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** infraestrutura, fundacao, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Configurar sistema de física básico para movimento e colisão.
>
> **Critério de Sucesso:** Personagem se move e colide corretamente.
>
> **Tempo Estimado:** 3-4 horas
>
> **Dependências:** 
> - Ciclo 1.1 (Setup Projeto) ✅
> - Ciclo 1.7 (Sistema de Input MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Física Funcional

### Micro-Tarefas

- [ ] **1.9.1** Configurar CharacterMovementComponent (1h)
  - Adicionar componente ao Character
  - Configurar propriedades básicas
  - Verificar configuração

- [ ] **1.9.2** Ajustar velocidade e aceleração (1h)
  - Configurar velocidade de movimento
  - Configurar aceleração
  - Testar movimento
  - Ajustar valores

- [ ] **1.9.3** Configurar colisões (Capsule) (1h)
  - Configurar Capsule Collision
  - Configurar BlockAll
  - Testar colisões
  - Verificar que não atravessa

- [ ] **1.9.4** Testar movimento e colisão (1h)
  - Testar movimento básico
  - Testar colisões com paredes
  - Verificar que tudo funciona
  - Ajustar se necessário

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de física funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Física e Interação](01-GDD/02-mecanicas/fisica-interacao) - Regras de física
- [TDD: Physics System](02-TDD/01-arquitetura/sistemas) - Sistema técnico de física
- [TDD: CharacterMovementComponent](02-TDD/02-api/components) - Componente de movimento

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**CharacterMovementComponent - Descrição Técnica:**

- **Objeto:** CharacterMovementComponent no Character
- **Estado Inicial:** Componente configurado, movimento desabilitado
- **Ação do Sistema:** Aplicar input de movimento
- **Reação do Sistema:**
  1. Ler input: `InputVector = GetInputVector()`
  2. Calcular velocidade: `Velocity = InputVector * MaxSpeed`
  3. Aplicar aceleração: `Velocity = Lerp(CurrentVelocity, TargetVelocity, Acceleration)`
  4. Aplicar movimento: `AddMovementInput(Velocity * DeltaTime)`
  5. Verificar colisões e ajustar posição

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] CharacterMovementComponent configurado
- [ ] Velocidade e aceleração ajustadas
- [ ] Colisões funcionam
- [ ] Testes passam

**Validação:** Personagem deve se mover suavemente e colidir corretamente com objetos.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 1.10:** Sistema de Iluminação MVP
- **Ciclo 4.2:** Personagem Controlável MVP

---

**Última atualização:** 2024-12-27


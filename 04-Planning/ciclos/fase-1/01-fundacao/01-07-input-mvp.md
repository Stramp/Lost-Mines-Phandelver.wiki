# Ciclo 1.7: Sistema de Input MVP

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** infraestrutura, fundacao, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar sistema básico de input (teclado e mouse) para controle do personagem.
>
> **Critério de Sucesso:** Personagem se move com WASD e rotaciona com mouse.
>
> **Tempo Estimado:** 5-7 horas
>
> **Dependências:** 
> - Ciclo 1.1 (Setup Projeto) ✅
> - Ciclo 1.9 (Sistema de Física MVP) - ou criar Character básico primeiro

>___
</details>

---

## 🎯 MVP: Input Funcional Básico

### Micro-Tarefas

- [ ] **1.7.1** Criar InputAction mappings (WASD, Mouse) (2h)
  - Criar Input Actions no editor
  - Configurar MoveForward (W/S)
  - Configurar MoveRight (A/D)
  - Configurar MouseLook (Mouse X/Y)
  - Verificar configuração

- [ ] **1.7.2** Configurar InputComponent no Character (1h)
  - Criar Character Blueprint base
  - Adicionar InputComponent
  - Bind Input Actions
  - Verificar bindings

- [ ] **1.7.3** Implementar movimento básico (WASD) (2h)
  - Implementar função MoveForward()
  - Implementar função MoveRight()
  - Integrar com CharacterMovementComponent
  - Testar movimento

- [ ] **1.7.4** Implementar rotação (Mouse) (1h)
  - Implementar função Look()
  - Integrar com CameraComponent
  - Testar rotação
  - Ajustar sensibilidade

- [ ] **1.7.5** Testar input no editor (1h)
  - Testar movimento WASD
  - Testar rotação com mouse
  - Verificar que funciona corretamente
  - Ajustar se necessário

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de input funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Controles e Inputs](01-GDD/02-mecanicas/controles-inputs) - Mapeamento de controles
- [TDD: Input System](02-TDD/05-guias/setup) - Sistema de input
- [TDD: Input Actions](02-TDD/02-api/components) - Input Actions configuradas

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Input Action "Move" - Descrição Técnica:**

- **Objeto:** InputAction "Move" configurado no Input Mapping Context
- **Estado Inicial:** InputAction não vinculado, sem callbacks
- **Ação do Jogador:** Pressionar tecla W/A/S/D (ou setas direcionais)
- **Reação do Sistema:**
  1. Ler valor do InputAction: `InputValue = GetInputActionValue("Move")`
  2. Converter para direção: `Direction = ConvertInputToDirection(InputValue)`
  3. Aplicar ao CharacterMovementComponent: `CharacterMovement->AddInputVector(Direction)`
  4. Atualizar animação baseado em velocidade

---
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Input Actions criadas e configuradas
- [ ] InputComponent configurado no Character
- [ ] Movimento WASD funciona
- [ ] Rotação com mouse funciona
- [ ] Testes passam

**Validação:** Personagem deve se mover suavemente com WASD e rotacionar com mouse no editor.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar mais inputs (pular, correr, etc.)
- **Expansão 2:** Suporte a gamepad
- **Expansão 3:** Sistema de keybindings customizáveis

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 1.8:** Câmera Top-Down MVP
- **Ciclo 4.2:** Personagem Controlável MVP

---

**Última atualização:** 2024-12-27


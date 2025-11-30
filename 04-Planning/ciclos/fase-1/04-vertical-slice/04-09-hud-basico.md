# Ciclo 4.9: HUD Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, ui, ux, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar HUD básico com HP bar, minimapa e hotbar.
>
> **Critério de Sucesso:** HUD exibe HP bar, minimapa básico e hotbar funcional.
>
> **Tempo Estimado:** 6-8 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 4.2 (Personagem Controlável MVP)
> - Ciclo 4.3 (Sistema de Combate Básico MVP)

>___
</details>

---

## 🎯 MVP: HUD Básico Funcional

### Micro-Tarefas

- [ ] **4.9.1** Criar Widget de HUD (1h)
  - Criar Widget Blueprint
  - Criar layout básico
  - Verificar Widget

- [ ] **4.9.2** Implementar HP bar (2h)
  - Criar barra de HP
  - Conectar com sistema de HP
  - Atualizar dinamicamente
  - Testar HP bar

- [ ] **4.9.3** Implementar minimapa básico (placeholder) (1h)
  - Criar placeholder de minimapa
  - Adicionar ao HUD
  - Verificar visual

- [ ] **4.9.4** Implementar hotbar básica (slots 1-0) (2h)
  - Criar slots de hotbar
  - Implementar atalhos de teclado (1-0)
  - Implementar visualização de itens
  - Testar hotbar

- [ ] **4.9.5** Testar HUD (1h)
  - Testar HP bar
  - Testar minimapa
  - Testar hotbar
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] HUD básico funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: UI/UX](01-GDD/07-ui-ux) - Interface de usuário
- [GDD: UI/UX - Wireframes](01-GDD/07-ui-ux/wireframes) - Wireframes do HUD
- [GDD: UI/UX - Fluxo de Navegação](01-GDD/07-ui-ux/fluxo-navegacao) - Fluxo de telas
- [TDD: UI System](02-TDD/01-arquitetura/sistemas) - Sistema técnico de UI

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**HP Bar - Descrição Técnica:**

- **Objeto:** Widget HPBar (ProgressBar) no HUD
- **Estado Inicial:** HPBar visível, valor = MaxHP
- **Ação do Sistema:** Personagem recebe dano (`TakeDamage(Damage)`)
- **Reação do Sistema:**
  1. Atualizar HP: `CurrentHP = CurrentHP - Damage`
  2. Calcular percentual: `Percent = CurrentHP / MaxHP`
  3. Atualizar barra: `HPBar.SetPercent(Percent)`
  4. Mudar cor se crítico: `IF Percent < 0.25 THEN HPBar.SetColor(RED)`
  5. Atualizar texto: `HPText.SetText(CurrentHP + "/" + MaxHP)`

**Hotbar - Descrição Técnica:**

- **Objeto:** Widget Hotbar com 10 slots (1-0)
- **Estado Inicial:** Hotbar visível, slots vazios
- **Ação do Jogador:** Pressionar tecla numérica (1-0)
- **Reação do Sistema:**
  1. Verificar se slot tem item: `IF Hotbar[Key].Item != NULL THEN`
  2. Usar item: `Hotbar[Key].Item.Use()`
  3. Atualizar cooldown: `Hotbar[Key].SetCooldown(Item.Cooldown)`
  4. Atualizar visual: `Hotbar[Key].UpdateVisual()`

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Widget de HUD criado
- [ ] HP bar funciona
- [ ] Minimapa básico implementado
- [ ] Hotbar funciona
- [ ] Testes passam

**Validação:** HUD deve exibir HP bar atualizando dinamicamente, minimapa básico e hotbar com atalhos funcionais.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar minimapa funcional completo
- **Expansão 2:** Adicionar barra de mana/spell slots
- **Expansão 3:** Adicionar barra de XP
- **Expansão 4:** Adicionar notificações e indicadores

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.10:** Teste Completo da Vertical Slice
- **Ciclo 19.2:** HUD Completo (Fase 3)

---

**Última atualização:** 2024-12-27


# Ciclo 6.7: Sistema de Death Saving Throws MVP

**Fase:** 2 - Meio  
**Categoria:** 6. Sistema de Combate Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de Death Saving Throws D&D 5e.
>
> **Critério de Sucesso:** Sistema rola d20, conta sucessos/falhas e aplica morte/estabilização.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** Ciclo 6.1 (Sistema de Ataques MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Death Saving Throws Funcional

### Micro-Tarefas

- [ ] **6.7.1** Implementar contador de sucessos/falhas (2h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Criar contador de sucessos
  - Criar contador de falhas
  - Gerenciar contadores
  - Testar contadores

- [ ] **6.7.2** Implementar rolagem d20 (10+ = sucesso) (1h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Implementar rolagem automática
  - Verificar se 10+ (sucesso) ou <10 (falha)
  - Atualizar contadores
  - Testar rolagem

- [ ] **6.7.3** Implementar 3 sucessos = estável (1h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Detectar 3 sucessos
  - Aplicar estado estável
  - Testar estabilização
  - Verificar estabilização

- [ ] **6.7.4** Implementar 3 falhas = morte (1h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Detectar 3 falhas
  - Aplicar estado morto
  - Testar morte
  - Verificar morte

- [ ] **6.7.5** Testar death saving throws (1h)
  - **Milestone:** Fase 2: Meio
  - **Label:** combate, gameplay, prioridade-media
  - Testar rolagem
  - Testar contadores
  - Testar estabilização
  - Testar morte
  - Verificar que tudo funciona

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Contador de sucessos/falhas funciona
- [ ] Rolagem d20 funciona (10+ = sucesso)
- [ ] 3 sucessos = estável funciona
- [ ] 3 falhas = morte funciona
- [ ] Testes passam

**Validação:** Sistema deve rolar d20 automaticamente, contar sucessos/falhas e aplicar morte/estabilização corretamente.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 6.8:** Sistema de Ressurreição MVP
- **Ciclo 6.9:** Feedback Visual Completo

---

**Última atualização:** 2024-12-27


# Ciclo 10.6: Limitações de Rest MVP

**Fase:** 2 - Meio  
**Categoria:** 10. Sistema de Rest e Recuperação  
**Status:** ⏳ Pendente  
**Prioridade:** 🟢 Baixa
**Milestone:** Fase 2: Meio
**Label:** rest, recuperacao, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar limitações de rest D&D 5e (combate recente, área segura).
>
> **Critério de Sucesso:** Sistema valida se pode fazer rest (sem combate recente, área segura).
>
> **Tempo Estimado:** 4-6 horas
>
> **Dependências:** 
> - Ciclo 10.1 (Sistema de Short Rest MVP)
> - Ciclo 10.2 (Sistema de Long Rest MVP)
> - Ciclo 4.3 (Sistema de Combate Básico MVP)

>___
</details>

---

## 🎯 MVP: Limitações de Rest Funcionais

### Micro-Tarefas

- [ ] **10.6.1** Implementar verificação de combate recente (2h)
  - Verificar se houve combate recente
  - Bloquear rest se combate recente
  - Testar verificação
  - Verificar verificação

- [ ] **10.6.2** Implementar verificação de área segura (1h)
  - Verificar se está em área segura
  - Bloquear rest se não estiver seguro
  - Testar verificação
  - Verificar verificação

- [ ] **10.6.3** Implementar outras limitações (1h)
  - Implementar outras limitações D&D 5e
  - Testar limitações
  - Verificar limitações

- [ ] **10.6.4** Testar limitações (1h)
  - Testar todas as limitações
  - Verificar que tudo funciona

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (se aplicável)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Documentação Relacionada](02-TDD/...) - Descrição
- [GDD: Documentação Relacionada](01-GDD/...) - Descrição (se aplicável)

**Ação:** Atualizar documentos acima ao completar este ciclo.
## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Verificação de combate recente funciona
- [ ] Verificação de área segura funciona
- [ ] Outras limitações funcionam
- [ ] Testes passam

**Validação:** Sistema deve validar corretamente se pode fazer rest (sem combate recente, área segura).

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 10.7:** UI de Rest MVP
- **Ciclo 10.8:** Sistema de Acampamento MVP

---

**Última atualização:** 2024-12-27


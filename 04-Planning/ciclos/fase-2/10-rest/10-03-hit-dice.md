# Ciclo 10.3: Sistema de Hit Dice MVP

**Fase:** 2 - Meio  
**Categoria:** 10. Sistema de Rest e Recuperação  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 2: Meio
**Label:** rest, recuperacao, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema de Hit Dice D&D 5e (quantidade por nível, uso em Short Rest).
>
> **Critério de Sucesso:** Sistema gerencia Hit Dice por nível, permite uso em Short Rest e recupera Hit Dice.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 2.2 (Data Table de Classes) ✅
> - Ciclo 7.1 (Sistema de Level Up MVP)

>___
</details>

---

## 🎯 MVP: Sistema de Hit Dice Funcional

### Micro-Tarefas

- [ ] **10.3.1** Implementar quantidade por nível (2h)
  - Calcular Hit Dice por nível
  - Carregar HitDie da Data Table
  - Gerenciar quantidade
  - Testar quantidade

- [ ] **10.3.2** Implementar uso em Short Rest (2h)
  - Permitir usar Hit Dice para recuperar HP
  - Validar Hit Dice disponíveis
  - Aplicar recuperação
  - Testar uso

- [ ] **10.3.3** Implementar recuperação de Hit Dice (1h)
  - Recuperar metade dos Hit Dice em Long Rest
  - Aplicar recuperação
  - Testar recuperação
  - Verificar recuperação

- [ ] **10.3.4** Testar Hit Dice (1h)
  - Testar quantidade por nível
  - Testar uso em Short Rest
  - Testar recuperação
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

- [ ] Quantidade por nível funciona
- [ ] Uso em Short Rest funciona
- [ ] Recuperação de Hit Dice funciona
- [ ] Testes passam

**Validação:** Sistema deve gerenciar Hit Dice corretamente por nível, permitir uso em Short Rest e recuperar metade em Long Rest.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 10.4:** Recuperação de Spell Slots MVP
- **Ciclo 10.5:** Recuperação de Habilidades de Classe MVP

---

**Última atualização:** 2024-12-27


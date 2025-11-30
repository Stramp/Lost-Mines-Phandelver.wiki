# Ciclo 7.7: Sistema de Saving Throws Completo

**Fase:** 2 - Meio  
**Categoria:** 7. Sistema de Personagem Completo  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 2: Meio
**Label:** personagem, sistemas, prioridade-media

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar sistema completo de saving throws D&D 5e (6 saving throws).
>
> **Critério de Sucesso:** Todos os 6 saving throws calculam modificadores corretamente com proficiência por classe.
>
> **Tempo Estimado:** 6-8 horas
>
> **Dependências:** 
> - Ciclo 2.2 (Data Table de Classes) ✅
> - Ciclo 3.3 (Ability Modifiers MVP) ✅
> - Ciclo 3.4 (Proficiency Bonus MVP) ✅

>___
</details>

---

## 🎯 MVP: Sistema de Saving Throws Completo Funcional

### Micro-Tarefas

- [ ] **7.7.1** Implementar 6 saving throws (1h)
  - Criar estrutura para 6 saves
  - Mapear saves para abilities
  - Verificar mapeamento

- [ ] **7.7.2** Implementar proficiência por classe (2h)
  - Carregar proficiências de saving throws da Data Table
  - Aplicar proficiência por classe
  - Testar proficiência
  - Verificar proficiência

- [ ] **7.7.3** Implementar cálculo de modificadores (2h)
  - Calcular modificador base (ability modifier)
  - Adicionar proficiência se aplicável
  - Testar cálculo
  - Verificar cálculo

- [ ] **7.7.4** Testar saving throws (1h)
  - Testar todos os 6 saves
  - Testar proficiência por classe
  - Testar cálculo de modificadores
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

- [ ] 6 saving throws implementados
- [ ] Proficiência por classe funciona
- [ ] Cálculo de modificadores funciona
- [ ] Testes passam

**Validação:** Todos os 6 saving throws devem calcular modificadores corretamente (ability modifier + proficiência se aplicável).

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 7.8:** Ficha de Personagem Completa (UI)
- **Ciclo 7.9:** Sistema de Proficiências Completo

---

**Última atualização:** 2024-12-27


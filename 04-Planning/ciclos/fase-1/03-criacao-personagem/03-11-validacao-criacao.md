# Ciclo 3.11: Validação de Criação MVP

**Fase:** 1 - Começo  
**Categoria:** 3. Criação de Personagem (MVP) - TDD  
**Status:** ⏳ Pendente  
**Prioridade:** 🟡 Média
**Milestone:** Fase 1: Começo
**Label:** criacao-personagem, personagem, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Implementar validação completa da criação de personagem.
>
> **Critério de Sucesso:** Validações funcionam corretamente (Point Buy, proficiências, requisitos).
>
> **Tempo Estimado:** 4-6 horas
>
> **Dependências:** 
> - Ciclo 3.1 (Point Buy MVP)
> - Ciclo 3.10 (Tela de Criação Completa MVP)

>___
</details>

---

## 🎯 MVP: Validação de Criação Funcional

### Micro-Tarefas

- [ ] **3.11.1** Implementar validação de requisitos (2h)
  - Validar requisitos de multiclassing (se aplicável)
  - Validar requisitos de feats (se aplicável)
  - Validar outras regras D&D 5e
  - Testar validações

- [ ] **3.11.2** Validar Point Buy (27 pontos) (1h)
  - Implementar validação de total
  - Validar que soma = 27 pontos
  - Exibir mensagem de erro se inválido
  - Testar validação

- [ ] **3.11.3** Validar proficiências (1h)
  - Validar proficiências de classe
  - Validar proficiências de background
  - Validar proficiências de raça
  - Testar validações

- [ ] **3.11.4** Testar validações (1h)
  - Testar casos válidos
  - Testar casos inválidos
  - Verificar mensagens de erro
  - Verificar que tudo funciona

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Sistema de validação funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Validation Helpers](02-TDD/02-api/utils/validation-helpers) - Funções de validação
- [TDD: Point Buy Algorithm](02-TDD/04-regras-dnd/criacao/point-buy-algorithm) - Validação de Point Buy
- [GDD: Criação de Personagem](01-GDD/02-mecanicas/sistemas-personagem) - Regras de validação

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Pseudocódigo de Validação (Alinhado com Compêndio)

**Validação de Point Buy:**

```
FUNCTION ValidatePointBuyAllocation(BaseScores: MAP<FName, INTEGER>) RETURNS BOOLEAN
    TotalCost = 0
    
    FOR EACH Ability IN BaseScores DO
        Score = BaseScores[Ability]
        Cost = CalculatePointBuyCost(Score)
        TotalCost = TotalCost + Cost
    END FOR
    
    IF TotalCost == 27 THEN
        RETURN TRUE  // Alocação válida
    ELSE IF TotalCost < 27 THEN
        ShowError("Pontos insuficientes: " + (27 - TotalCost))
        RETURN FALSE
    ELSE
        ShowError("Pontos excedidos: " + (TotalCost - 27))
        RETURN FALSE
    END IF
END FUNCTION
```

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Validação de requisitos implementada
- [ ] Validação de Point Buy funciona
- [ ] Validação de proficiências funciona
- [ ] Testes passam

**Validação:** Sistema deve validar corretamente criação de personagem e exibir mensagens de erro apropriadas.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 3.12:** Teste de Integração MVP
- **Ciclo 4.1:** Mapa Básico MVP

---

**Última atualização:** 2024-12-27


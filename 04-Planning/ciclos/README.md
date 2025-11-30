# Estrutura de Ciclos de Execução

**Data:** 2024-12-27

**Baseado em:** [Plano de Execução Solo](04-Planning/04-Planning/plano-execucao-solo) e [Metodologia Personal Kanban + Espiral](04-Planning/04-Planning/metodologia/personal-kanban-espiral)

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> Esta pasta contém todos os ciclos de execução organizados por fase, categoria e subpastas.
>
> **Estrutura Hierárquica:**
>
> ```
> ciclos/
> ├── fase-1/                    # Fase 1: Fundação e Vertical Slice
> │   ├── 01-fundacao/           # Ciclos 1.1 a 1.10
> │   ├── 02-data-tables/        # Ciclos 2.1 a 2.6
> │   ├── 03-criacao-personagem/ # Ciclos 3.1 a 3.12
> │   └── 04-vertical-slice/     # Ciclos 4.1 a 4.10
> ├── fase-2/                    # Fase 2: Sistemas Completos
> │   ├── 05-data-tables/         # Ciclos 5.1 a 5.8
> │   ├── 06-combate/            # Ciclos 6.1 a 6.10
> │   ├── 07-personagem/         # Ciclos 7.1 a 7.10
> │   ├── 08-equipamento/        # Ciclos 8.1 a 8.10
> │   ├── 09-spellcasting/       # Ciclos 9.1 a 9.10
> │   ├── 10-rest/               # Ciclos 10.1 a 10.8
> │   ├── 11-dialogos-quests/    # Ciclos 11.1 a 11.10
> │   ├── 12-ia/                 # Ciclos 12.1 a 12.10
> │   ├── 13-economia-loot/      # Ciclos 13.1 a 13.10
> │   └── 14-progressao/         # Ciclos 14.1 a 14.10
> └── fase-3/                    # Fase 3: Conteúdo e Polimento
>     ├── 15-capitulo-1/         # Ciclos 15.1 a 15.7
>     ├── 16-capitulo-2/         # Ciclos 16.1 a 16.8
>     ├── 17-capitulo-3/         # Ciclos 17.1 a 17.5
>     ├── 18-capitulo-4/         # Ciclos 18.1 a 18.8
>     ├── 19-ui-ux/              # Ciclos 19.1 a 19.10
>     ├── 20-audio/              # Ciclos 20.1 a 20.10
>     ├── 21-polimento/          # Ciclos 21.1 a 21.10
>     └── 22-finalizacao/        # Ciclos 22.1 a 22.8
> ```
>
> **Padrão de Nomenclatura:**
>
> - `XX-YY-nome-ciclo.md` onde:
>   - `XX` = Número da categoria (01, 02, 03, etc.)
>   - `YY` = Número do ciclo dentro da categoria (01, 02, 03, etc.)
>   - `nome-ciclo` = Nome descritivo do ciclo
>   - Arquivos organizados em subpastas por categoria para melhor navegação

>___
</details>

---

## 📋 Estrutura de um Ciclo

Cada ciclo segue este padrão:

### 1. Cabeçalho

```markdown
# Ciclo X.Y: Nome do Ciclo

**Fase:** X - Nome da Fase
**Categoria:** Y. Nome da Categoria
**Status:** ⏳ Pendente / 🔄 Em Progresso / ✅ Concluído
**Prioridade:** 🔴 Crítica / 🟡 Média / 🟢 Baixa
```

### 2. Visão Geral

```markdown
<details open>
<summary>📊 Visão Geral</summary>

> **Objetivo:** [O que este ciclo entrega]
> **Critério de Sucesso:** [Como validar que está completo]
> **Tempo Estimado:** [X-Y horas]
> **Dependências:** [Ciclos anteriores necessários]

>___
</details>
```

### 3. Micro-Tarefas

```markdown
## 🎯 MVP: [Nome do MVP]

### Micro-Tarefas

- [ ] **X.Y.Z** Nome da tarefa (Xh)
  - Subtarefa 1
  - Subtarefa 2
  - Verificar resultado
```

### 4. Critério de Sucesso

```markdown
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

- [ ] Item 1
- [ ] Item 2
- [ ] Item 3

**Validação:** [Como testar]
```

### 5. Próximos Ciclos

```markdown
## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo X.Y+1:** Próximo ciclo
```

---

## 🎯 Princípios dos Ciclos

### 1. MVP Primeiro

Cada ciclo entrega um MVP funcional e testável antes de expandir.

### 2. Micro-Tarefas (2-4 horas)

Cada micro-tarefa deve ser completável em uma sessão de trabalho.

### 3. Critério de Sucesso Claro

Cada ciclo tem critérios objetivos e verificáveis.

### 4. Dependências Explícitas

Cada ciclo lista claramente suas dependências.

### 5. Expansões Incrementais

Após MVP funcionar, expandir gradualmente.

---

## 📊 Status dos Ciclos

### Fase 1: Começo

- **Total:** ~40 ciclos
- **Concluídos:** ~10 ciclos ✅
- **Em Progresso:** ~5 ciclos 🔄
- **Pendentes:** ~25 ciclos ⏳

### Fase 2: Meio

- **Total:** ~30 ciclos
- **Concluídos:** 0 ciclos
- **Em Progresso:** 0 ciclos
- **Pendentes:** ~30 ciclos ⏳

### Fase 3: Fim

- **Total:** ~20 ciclos
- **Concluídos:** 0 ciclos
- **Em Progresso:** 0 ciclos
- **Pendentes:** ~20 ciclos ⏳

---

## 🔄 Como Usar os Ciclos

### 1. Escolher Ciclo

- Verificar dependências (devem estar completas)
- Verificar prioridade
- Escolher 1-2 ciclos para trabalhar

### 2. Executar Micro-Tarefas

- Trabalhar em 1-2 micro-tarefas por vez (WIP limitado)
- Completar em 2-4 horas
- Testar imediatamente após completar

### 3. Validar Critério de Sucesso

- Verificar todos os itens do critério
- Testar validação
- Marcar ciclo como completo quando todos os critérios passam

### 4. Mover para Próximo Ciclo

- Atualizar status do ciclo
- Mover para próximo ciclo
- Repetir processo

---

## 📚 Referências

- [Índice de Ciclos](04-Planning/ciclos/00-indice-ciclos) - Lista completa de todos os ciclos
- [Estrutura de Organização](04-Planning/ciclos/ESTRUTURA) - Documentação detalhada da estrutura de pastas
- [Plano de Execução Solo](04-Planning/04-Planning/plano-execucao-solo) - Lista completa de micro-tarefas
- [Metodologia Personal Kanban + Espiral](04-Planning/04-Planning/metodologia/personal-kanban-espiral) - Metodologia aplicada

---

**Última atualização:** 2024-12-27


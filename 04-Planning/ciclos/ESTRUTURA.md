# Estrutura de Organização dos Ciclos

**Data:** 2024-12-27  
**Última Reorganização:** 2024-12-27

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> Os ciclos estão organizados em **subpastas por categoria** dentro de cada fase para melhor navegação e organização.
>
> **Estrutura:** `fase-X/XX-categoria/XX-YY-nome-ciclo.md`
>
> **Benefícios:**
>
> - ✅ Navegação mais fácil (ciclos relacionados agrupados)
> - ✅ Organização clara por categoria
> - ✅ Estrutura escalável (fácil adicionar novos ciclos)
> - ✅ Separação lógica de responsabilidades

>___
</details>

---

## 🚀 FASE 1: COMEÇO (Fundação e Vertical Slice)

### Estrutura de Subpastas

```
fase-1/
├── 01-fundacao/              # 10 ciclos (1.1 a 1.10)
│   ├── 01-01-setup-projeto.md
│   ├── 01-02-logging-mvp.md
│   ├── 01-03-arquitetura-componentes.md
│   ├── 01-04-data-tables-base.md
│   ├── 01-05-data-assets-base.md
│   ├── 01-06-salvamento-mvp.md
│   ├── 01-07-input-mvp.md
│   ├── 01-08-camera-topdown.md
│   ├── 01-09-fisica-mvp.md
│   └── 01-10-iluminacao-mvp.md
│
├── 02-data-tables/           # 6 ciclos (2.1 a 2.6)
│   ├── 02-01-race-datatable.md
│   ├── 02-02-class-datatable.md
│   ├── 02-03-background-datatable.md
│   ├── 02-04-skill-datatable.md
│   ├── 02-05-proficiency-datatable.md
│   └── 02-06-item-datatable.md
│
├── 03-criacao-personagem/    # 12 ciclos (3.1 a 3.12)
│   ├── 03-01-point-buy-mvp.md
│   ├── 03-02-race-bonus-mvp.md
│   ├── 03-03-ability-modifiers-mvp.md
│   ├── 03-04-proficiency-bonus-mvp.md
│   ├── 03-05-ac-base-mvp.md
│   ├── 03-06-hp-maxhp-mvp.md
│   ├── 03-07-ui-race-selection.md
│   ├── 03-08-ui-class-selection.md
│   ├── 03-09-ui-background-selection.md
│   ├── 03-10-character-creation-complete.md
│   ├── 03-11-validacao-criacao.md
│   └── 03-12-teste-integracao.md
│
└── 04-vertical-slice/        # 10 ciclos (4.1 a 4.10)
    ├── 04-01-mapa-basico.md
    ├── 04-02-personagem-controlavel.md
    ├── 04-03-combate-basico.md
    ├── 04-04-inimigo-goblin.md
    ├── 04-05-interacao-basica.md
    ├── 04-06-dialogo-basico.md
    ├── 04-07-inventario-basico.md
    ├── 04-08-save-load-funcional.md
    ├── 04-09-hud-basico.md
    └── 04-10-vertical-slice-completo.md
```

**Total Fase 1:** 38 ciclos organizados em 4 subpastas

---

## 🏗️ FASE 2: MEIO (Sistemas Completos)

### Estrutura de Subpastas

```
fase-2/
├── 05-data-tables/           # 8 ciclos (5.1 a 5.8)
├── 06-combate/               # 10 ciclos (6.1 a 6.10)
├── 07-personagem/            # 10 ciclos (7.1 a 7.10)
├── 08-equipamento/           # 10 ciclos (8.1 a 8.10)
├── 09-spellcasting/          # 10 ciclos (9.1 a 9.10)
├── 10-rest/                  # 8 ciclos (10.1 a 10.8)
├── 11-dialogos-quests/       # 10 ciclos (11.1 a 11.10)
├── 12-ia/                    # 10 ciclos (12.1 a 12.10)
├── 13-economia-loot/         # 10 ciclos (13.1 a 13.10)
└── 14-progressao/            # 10 ciclos (14.1 a 14.10)
```

**Total Fase 2:** ~96 ciclos organizados em 10 subpastas

---

## 🎯 FASE 3: FIM (Conteúdo e Polimento)

### Estrutura de Subpastas

```
fase-3/
├── 15-capitulo-1/            # 7 ciclos (15.1 a 15.7)
├── 16-capitulo-2/            # 8 ciclos (16.1 a 16.8)
├── 17-capitulo-3/            # 5 ciclos (17.1 a 17.5)
├── 18-capitulo-4/            # (ciclos 18.1 a 18.8)
├── 19-ui-ux/                 # (ciclos 19.1 a 19.10)
├── 20-audio/                 # (ciclos 20.1 a 20.10)
├── 21-polimento/             # (ciclos 21.1 a 21.10)
└── 22-finalizacao/           # (ciclos 22.1 a 22.8)
```

**Total Fase 3:** ~60+ ciclos organizados em 8 subpastas

---

## 📋 Padrão de Nomenclatura

### Estrutura de Pastas

```
fase-X/XX-categoria/
```

Onde:
- `X` = Número da fase (1, 2, 3)
- `XX` = Número da categoria (01, 02, 03, etc.)
- `categoria` = Nome descritivo da categoria (kebab-case)

### Estrutura de Arquivos

```
XX-YY-nome-ciclo.md
```

Onde:
- `XX` = Número da categoria (01, 02, 03, etc.)
- `YY` = Número do ciclo dentro da categoria (01, 02, 03, etc.)
- `nome-ciclo` = Nome descritivo do ciclo (kebab-case)

### Exemplos

- **Ciclo 3.1:** `fase-1/03-criacao-personagem/03-01-point-buy-mvp.md`
- **Ciclo 6.5:** `fase-2/06-combate/06-05-criticos-mvp.md`
- **Ciclo 15.2:** `fase-3/15-capitulo-1/15-02-encontros-capitulo-1.md`

---

## 🔄 Como Navegar

### Por Índice

Use o [Índice de Ciclos](04-Planning/ciclos/00-indice-ciclos) que contém links para todos os ciclos organizados por fase e categoria.

### Por Estrutura de Pastas

1. Navegue até a fase desejada (`fase-1/`, `fase-2/`, `fase-3/`)
2. Entre na subpasta da categoria (`01-fundacao/`, `02-data-tables/`, etc.)
3. Encontre o ciclo pelo número (`03-01-point-buy-mvp.md`)

### Por Busca

Use a busca do editor para encontrar ciclos por:
- Nome do ciclo
- Número do ciclo (ex: "3.1")
- Categoria (ex: "criacao-personagem")

---

## ✅ Benefícios da Nova Estrutura

1. **Organização Clara:** Ciclos relacionados agrupados por categoria
2. **Navegação Fácil:** Estrutura hierárquica intuitiva
3. **Escalabilidade:** Fácil adicionar novos ciclos sem poluir pasta principal
4. **Manutenção:** Mais fácil encontrar e atualizar ciclos relacionados
5. **Clareza:** Estrutura reflete a organização lógica do projeto

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Testes passando (se aplicável)
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Estrutura de Ciclos](02-TDD/05-guias/uso/workflows) - Estrutura e organização
- [GDD: N/A](01-GDD/...) - Não aplicável diretamente ao GDD

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

**Última atualização:** 2024-12-27


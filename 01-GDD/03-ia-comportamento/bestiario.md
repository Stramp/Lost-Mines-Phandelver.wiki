# 3.1. Bestiário

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>👹 Bestiário</b></summary>

> Catálogo de todos os inimigos da campanha Minas de Phandelver.

>___
</details>

---

## Estrutura de Dados para Inimigos

- **Nome:** Nome do inimigo
- **HP:** Pontos de vida máximos
- **AC:** Armor Class
- **Dano:** Dano por ataque
- **Velocidade:** Velocidade de movimento
- **Comportamento:** Tipo de IA (Agressivo, Defensivo, Fuga, etc.)
- **Loot:** Tabela de loot (probabilidades de drop)

---

## Catálogo de Criaturas

### Humanóides

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">👤 Humanóides</summary>

> Criaturas humanoides que aparecem na campanha.
>
> - [**Goblin**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/goblin/goblin) - HP 7, AC 15, Comportamento: Agressivo (Emboscada)
> - [**Bugbear**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/bugbear/bugbear) - HP 27, AC 16, Comportamento: Agressivo (Líder)
> - [**Orc**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/orc/orc) - HP 15, AC 13, Comportamento: Agressivo (Berserker)
> - [**Doppelganger**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/doppelganger/doppelganger) - HP 52, AC 14, Comportamento: Tático (Infiltração)
> - [**Redbrand (Bandido)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/redbrand/redbrand) - HP 16, AC 14, Comportamento: Agressivo (Gangue)
>
>___

</details>

### Mortos-Vivos

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">💀 Mortos-Vivos</summary>

> Criaturas mortas-vivas animadas por magia.
>
> - [**Zombie**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/mortos-vivos/zombie/zombie) - HP 22, AC 8, Comportamento: Agressivo (Persistente)
> - [**Skeleton (Esqueleto)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/mortos-vivos/skeleton/skeleton) - HP 13, AC 13, Comportamento: Agressivo (Ranged/Melee)
> - [**Ghoul**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/mortos-vivos/ghoul/ghoul) - HP 22, AC 12, Comportamento: Agressivo (Paralisador)
> - [**Flameskull (Caveira Flamejante)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/mortos-vivos/flameskull/flameskull) - HP 40, AC 13, Comportamento: Tático (Mágico)
>
>___

</details>

### Aberrações

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">👁️ Aberrações</summary>

> Criaturas estranhas e mágicas.
>
> - [**Nothic**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/aberracoes/nothic/nothic) - HP 45, AC 15, Comportamento: Tático (Mágico)
>
>___

</details>

### Dragões

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🐉 Dragões</summary>

> Dragões poderosos encontrados na campanha.
>
> - [**Green Dragon (Venomfang)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/dragoes/green-dragon/green-dragon) - HP 136, AC 18, Comportamento: Tático (Boss)
>
>___

</details>

### Plantas

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🌿 Plantas</summary>

> Plantas animadas e hostis.
>
> - [**Twig Blight**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/plantas/twig-blight/twig-blight) - HP 4, AC 13, Comportamento: Emboscada (Agressivo)
> - [**Needle Blight**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/plantas/needle-blight/needle-blight) - HP 11, AC 12, Comportamento: Agressivo (Ranged/Melee)
>
>___

</details>

### Monstruosidades

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🦟 Monstruosidades</summary>

> Criaturas monstruosas diversas.
>
> - [**Stirge**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/monstruosidades/stirge/stirge) - HP 2, AC 14, Comportamento: Agressivo (Parasita)
> - [**Giant Spider (Aranha Gigante)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/monstruosidades/giant-spider/giant-spider) - HP 26, AC 14, Comportamento: Emboscada (Agressivo)
>
>___

</details>

### Oozes

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🟡 Oozes</summary>

> Criaturas gelatinosas e ácidas.
>
> - [**Ochre Jelly**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/oozes/ochre-jelly/ochre-jelly) - HP 45, AC 8, Comportamento: Agressivo (Persistente)
>
>___

</details>

### NPCs

<details>
<summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">👥 NPCs</summary>

> Personagens não-jogadores importantes da campanha.
>
> - [**Gundren Busca-Rocha**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/gundren-busca-rocha/gundren-busca-rocha) - Anão mercador, contratante inicial
> - [**Sildar Hallwinter**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/sildar-hallwinter/sildar-hallwinter) - Guerreiro da Guilda dos Lordes
> - [**Iarno "Cajavidro" Albrek**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/iarno-cajavidro/iarno-cajavidro) - Mago, líder dos Redbrands
> - [**Linene Graywind**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/linene-graywind/linene-graywind) - Proprietária do Empório Leão
> - [**Harbin Wester**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/harbin-wester/harbin-wester) - Prefeito de Phandalin
> - [**Daran Edermath**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/daran-edermath/daran-edermath) - Cavaleiro aposentado
> - [**Sister Garaele**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/sister-garaele/sister-garaele) - Clériga de Tymora
> - [**Qelline Alderleaf**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/qelline-alderleaf/qelline-alderleaf) - Halfling fazendeira
> - [**Reidoth**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/npcs/reidoth/reidoth) - Druida de Thundertree
>
>___

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Resumo por Nível de Dificuldade</b></summary>

> Resumo das criaturas organizadas por nível de dificuldade (Challenge Rating).
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🟢 Fácil (CR 1/8 - 1/4)</summary>
>
> > Criaturas de baixo nível, adequadas para encontros iniciais.
> >
> > - Goblin
> > - Twig Blight
> > - Stirge
> > - Skeleton
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🟡 Médio (CR 1/2 - 2)</summary>
>
> > Criaturas de nível intermediário, desafios moderados.
> >
> > - Bugbear
> > - Orc
> > - Zombie
> > - Ghoul
> > - Needle Blight
> > - Giant Spider
> > - Redbrand
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🟠 Difícil (CR 3 - 5)</summary>
>
> > Criaturas de alto nível, encontros desafiadores.
> >
> > - Doppelganger
> > - Nothic
> > - Flameskull
> > - Ochre Jelly
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🔴 Boss (CR 6+)</summary>
>
> > Criaturas de nível boss, encontros épicos.
> >
> > - [**Nezznar, o "Black Spider" (Aranha Negra)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/humanoides/nezznar-black-spider/nezznar-black-spider) - HP 27, AC 12, Comportamento: Tático (Boss Final)
> > - [**Green Dragon (Venomfang)**](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/bestiario/dragoes/green-dragon/green-dragon) - HP 136, AC 18, Comportamento: Tático (Boss)
>
> </details>
>
>___

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Tabela Completa</b></summary>

> Link para planilha ou Data Table do Unreal Engine.
>
> [Link para planilha ou Data Table do Unreal]
>
>___

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>ℹ️ Informações sobre as Fichas</b></summary>

> Todas as fichas detalhadas estão disponíveis nos links acima. Cada criatura possui:
>
> - Estatísticas completas (HP, AC, Atributos)
> - Ações e traços especiais
> - Comportamento de IA detalhado
> - Tabela de loot
> - Observações sobre uso na campanha
>
>___

</details>

---

## 📝 Changelog

| Versão | Data | Alteração |
|--------|------|-----------|
| v1.0 | 2024-12-27 | Versão inicial - Catálogo completo de inimigos da campanha Minas de Phandelver |

**Navegação:** [← Voltar ao Índice](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/index) | [→ Próxima: FSM](01-GDD/03-ia-comportamento/01-GDD/03-ia-comportamento/fsm)

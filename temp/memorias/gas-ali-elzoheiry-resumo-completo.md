# Gameplay Ability System (GAS) - Resumo Completo (Ali Elzoheiry)

**Fonte:** Tutorial Series do Ali Elzoheiry
**Data:** 2024-11-25
**Contexto:** Arquitetura completa de GAS para Action RPG com Unreal Engine

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Resumo Executivo</b></summary>

> **Arquitetura Principal:** Híbrida de Persistência (C++ + Blueprint)
>
> **Três Pilares Fundamentais:**
> 1. **Dados (C++):** Atributos e lógica complexa de processamento
> 2. **Lógica Visual (Blueprint):** Habilidades e fluxo de animações
> 3. **Comunicação (Tags e Events):** Sistema desacoplado via ASC
>
> **Princípio Central:** Nada é "hardcoded". Tudo se comunica via Tags, Events e Delegates.

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>1️⃣ Setup e Arquitetura Base (Part 1)</b></summary>

> **Técnica Principal:** Arquitetura Híbrida de Persistência
>
> **Implementação:**
>
> **Classe Base C++:**
> - Cria uma `CharacterBase` que herda de `ACharacter`
> - Implementa a interface `IAbilitySystemInterface`
>
> **Localização do ASC (Ability System Component):**
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">👤 Player</summary>
>
> > O ASC é criado no **PlayerState**.
> >
> > **Motivo:** Em multiplayer, se o peão morre, o PlayerState persiste, mantendo:
> > - Atributos (vida/mana) intactos
> > - Habilidades intactas
> > - Estado do jogador preservado
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🤖 Inimigos (AI)</summary>
>
> > O ASC é criado no **próprio Character**.
> >
> > **Motivo:** Inimigos não respawnam com persistência de dados:
> > - Morreu = destruiu
> > - Não precisa persistir entre mortes
>
> </details>
>
> **Inicialização (`InitAbilityActorInfo`):**
> - Feita em momentos distintos para garantir replicação correta:
>   - **Server:** No `PossessedBy`
>   - **Client:** No `OnRep_PlayerState`

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>2️⃣ Habilidades Simples: Dash (Part 2)</b></summary>

> **Técnica Principal:** Habilidades em Blueprint e Tags
>
> **Implementação:**
>
> **Gameplay Ability (GA):**
> - Cria a lógica em BP (`GA_Dash`)
>
> **Input Binding:**
> - Associa um Input Action (Enhanced Input) a uma Gameplay Tag ou ID
> - O ASC ativa a habilidade correspondente àquela tag
>
> **Lógica de Ativação:**
> 1. `ActivateAbility`
> 2. Toca Animação (Montage)
> 3. Aplica Força (`LaunchCharacter`)
> 4. `EndAbility`
>
> **Cancelamento:**
> - Configura a habilidade para ser cancelada automaticamente
> - Se certas Tags (ex: `State.Dead`) estiverem presentes, cancela

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>3️⃣ Atributos e Efeitos (Part 3)</b></summary>

> **Técnica Principal:** AttributeSet em C++ e Modificadores via BP
>
> **Implementação:**
>
> **AttributeSet:**
> - Define atributos (`Health`, `MaxHealth`, `Stamina`)
> - Usa macros `ATTRIBUTE_ACCESSORS` para gerar Getters/Setters automáticos
>
> **Replication:**
> - Usa `DOREPLIFETIME_CONDITION_NOTIFY` para sincronizar atributos
> - Sincroniza com a UI do cliente
>
> **Gameplay Effects (GE):**
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">⏱️ Duration</summary>
>
> > Para recarga (Cooldown)
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">⚡ Instant</summary>
>
> > Para custos (reduz Stamina imediatamente)
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">♾️ Infinite</summary>
>
> > Para regeneração passiva (Regen Stamina)
>
> </details>
>
> **Custo e Cooldown:**
> - Vincula GEs específicos nos campos:
>   - `CostGameplayEffectClass`
>   - `CooldownGameplayEffectClass`
> - Da Habilidade

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>4️⃣ UI e Widgets (Part 4)</b></summary>

> **Técnica Principal:** UI Reativa (Event-Driven)
>
> **Implementação:**
>
> **Desacoplamento:**
> - A UI **não verifica valores no Tick**
> - Ela se inscreve (Bind) em Delegates do ASC
>
> **Atributos:**
> - Usa `GetGameplayAttributeValueChangeDelegate` para ouvir quando:
>   - Vida/Mana muda
>   - Atualiza a barra automaticamente
>
> **Habilidades:**
> - Escuta mudanças de Tags de Cooldown
> - Usa `RegisterGameplayTagEvent`
> - Desenha o overlay escuro no ícone da habilidade quando ela está indisponível

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>5️⃣ Dano e Cura (Part 5)</b></summary>

> **Técnica Principal:** Meta-Atributos e PostGameplayEffectExecute
>
> **Implementação:**
>
> **Meta-Atributo:**
> - Cria um atributo "falso" chamado `IncomingDamage` no C++
> - Não é exibido na UI, apenas usado para processamento
>
> **Fluxo de Dano:**
> 1. O GameplayEffect aplica valor ao `IncomingDamage`
> 2. No C++ (`PostGameplayEffectExecute`), ele captura esse valor
> 3. Deduz da Vida real (`Health = Health - IncomingDamage`)
> 4. Zera o `IncomingDamage` para o próximo golpe
>
> **Clamping:**
> - Usa a função `PreAttributeChange`
> - Garante que a Vida nunca exceda `MaxHealth` ou caia abaixo de `0`
> - Antes mesmo da modificação ocorrer

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>6️⃣ Sistema de Armas (Part 6)</b></summary>

> **Técnica Principal:** Componente Gerenciador e Gameplay Tags
>
> **Implementação:**
>
> **Actor Spawning:**
> - As armas são Atores normais
> - Anexados a Sockets do esqueleto
>
> **Weapon Data Asset:**
> - Cria um DataAsset para guardar:
>   - Mesh da arma
>   - Animações associadas
>   - **Crucialmente:** Quais Habilidades (Classes) a arma concede
>
> **Granting:**
> - Ao equipar, o sistema lê o DataAsset
> - Chama `GiveAbility` no ASC
> - Dá os ataques daquela arma ao player

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>7️⃣ Multiplayer (Part 7)</b></summary>

> **Técnica Principal:** Replication Modes e Prediction
>
> **Implementação:**
>
> **Replication Mode:**
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">👤 Player</summary>
>
> > Define como **Mixed** para o Player:
> > - O dono vê tudo
> > - Outros veem o essencial
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🤖 AI</summary>
>
> > Define como **Minimal** para AI:
> > - Apenas o servidor controla
> > - Clientes apenas veem o resultado visual
>
> </details>
>
> **NetMulticast:**
> - Para tocar sons/partículas que precisam aparecer para todos
> - A lógica (dano) roda apenas no servidor (`HasAuthority`)

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>8️⃣ Concedendo Habilidades (Part 8)</b></summary>

> **Técnica Principal:** Ponteiros de Habilidade (FGameplayAbilitySpecHandle)
>
> **Implementação:**
>
> **Função Customizada:**
> - Cria uma função customizada em C++ para gerenciar a troca de armas
>
> **Armazenamento:**
> - Armazena os Handles (identificadores) das habilidades concedidas
> - Em uma lista (`TArray<FGameplayAbilitySpecHandle>`)
>
> **Troca de Arma:**
> - Ao trocar de arma:
>   1. Usa esses handles para remover (`ClearAbility`) as habilidades antigas
>   2. Antes de adicionar as novas
>   3. Evita vazamento de memória ou habilidades duplicadas

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>9️⃣ Combate Melee (Part 9)</b></summary>

> **Técnica Principal:** Motion Warping e Animation Notifies
>
> **Implementação:**
>
> **Motion Warping:**
> - Usa o plugin para ajustar a translação do personagem durante a animação
> - Garante que ele "deslize" até o inimigo para o golpe conectar visualmente
>
> **Hit Detection:**
> - **Não usa colisão física constante**
> - Usa AnimNotifies na animação do ataque
> - Ativa/desativa o trace (raio de colisão) apenas no momento exato do golpe

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔟 Combos e Modularidade (Part 10)</b></summary>

> **Técnica Principal:** Gameplay Events e State Machine via Tags
>
> **Implementação:**
>
> **Modularidade:**
> - Cria uma Habilidade Pai (`GA_MeleeBase`)
> - Contém a lógica de tocar montages e aplicar dano
> - As habilidades filhas apenas definem qual Montage tocar
>
> **Combos:**
> 1. Toca Animação 1
> 2. Aguarda um GameplayEvent (input do jogador)
> 3. Se receber o evento dentro da janela de tempo (definida por Tags):
>    - Cancela a animação atual
>    - Inicia a próxima (Animação 2)
>
> **Gameplay Tags:**
> - Usa tags como `Status.Uninterruptible`
> - Impede que o jogador cancele o ataque no meio da animação

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>1️⃣1️⃣ Projéteis (Part 11)</b></summary>

> **Técnica Principal:** WaitGameplayEvent e Atores Replicados
>
> **Implementação:**
>
> **Spawn:**
> - A habilidade spawna um Ator Projétil (`SpawnActorDeferred`)
>
> **Configuração de Efeito:**
> - Passa o `GameplayEffectSpecHandle` (que contém o dano calculado)
> - Para dentro do projétil no momento do spawn
>
> **Aplicação:**
> - Quando o projétil colide (`OnOverlap`):
>   - Usa o Handle que carregou
>   - Para aplicar o efeito no alvo
> - **Garante:** O dano é calculado com base nos atributos do atirador no momento do tiro, não no impacto

</details>

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🎯 Resumo Final - The Big Picture</b></summary>

> **O sistema do Ali Elzoheiry organiza o GAS em três pilares:**
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">💾 Dados (C++)</summary>
>
> > - Atributos (Vida, Mana)
> > - Lógica complexa de processamento de dano
> > - Fica no C++ para:
> >   - Performance
> >   - Segurança (Replication)
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">🎨 Lógica Visual (Blueprint)</summary>
>
> > - As Habilidades (GAs) são feitas em Blueprint
> > - Para facilitar o vínculo com:
> >   - Animações
> >   - VFX
> > - Elas controlam o fluxo:
> >   - Start → Play Montage → Wait Event → End
>
> </details>
>
> <details>
> <summary style="background-color: #d8d8d8; padding: 3px 6px; border-radius: 3px;">📡 Comunicação (Tags e Events)</summary>
>
> > - Nada é "hardcoded"
> > - A UI ouve mudanças de Tags
> > - Os Combos dependem de Eventos
> > - O Dano depende de Meta-Atributos
> > - **Tudo é desacoplado através do Ability System Component**
>
> </details>

</details>

---

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📋 Conceitos-Chave para Memorizar</b></summary>

> **1. Persistência:**
> - Player: ASC no PlayerState (persiste entre mortes)
> - AI: ASC no Character (destrói com o personagem)
>
> **2. Meta-Atributos:**
> - Atributos "falsos" usados apenas para processamento
> - Exemplo: `IncomingDamage` → processa → aplica em `Health`
>
> **3. Desacoplamento:**
> - UI não usa Tick
> - Usa Delegates e Tags para reagir a mudanças
>
> **4. Modularidade:**
> - Habilidades base em C++ ou BP pai
> - Filhas apenas definem parâmetros (Montage, Efeito)
>
> **5. Replication:**
> - Mixed para Player (dono vê tudo)
> - Minimal para AI (servidor controla)
>
> **6. Handles:**
> - Armazenar `FGameplayAbilitySpecHandle` para gerenciar concessão/remoção
> - Evita vazamento de memória

</details>

---

**Referências:**
- Tutorial Series: Ali Elzoheiry - Gameplay Ability System
- Unreal Engine 5.7 GAS Documentation

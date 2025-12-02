# Arquitetura Técnica e Metodologias de Locomoção na Unreal Engine 5.7: Um Relatório Exaustivo sobre Sistemas AAA

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Sumário Executivo</b></summary>

> A indústria de desenvolvimento de jogos de alto desempenho (AAA) atravessa um ponto de inflexão crítico com o lançamento da Unreal Engine 5.7. Durante mais de uma década, o CharacterMovementComponent (CMC) serviu como a espinha dorsal inquestionável para a movimentação em rede, sustentando desde shooters competitivos como Valorant até experiências massivas como Fortnite. No entanto, a crescente demanda por mundos abertos dinâmicos, a necessidade de comportamentos emergentes complexos e a integração de animações procedurais de alta fidelidade expuseram as limitações arquiteturais desse sistema monolítico.
>
> Este relatório técnico oferece uma análise exaustiva e profunda dos sistemas de movimento disponíveis na Unreal Engine 5.7, focando na transição estratégica do legado CMC para o ecossistema modular do Mover Plugin (anteriormente Mover 2.0). Investigamos as práticas de engenharia utilizadas por especialistas para construir sistemas escaláveis, dissecando a dicotomia entre C++ e Blueprints, a integração com o Gameplay Ability System (GAS) e a implementação de técnicas de animação de próxima geração, como Motion Matching.
>
> **Principais Conclusões:**
>
> - ✅ O Mover Plugin representa uma mudança de paradigma fundamental na arquitetura de movimento
> - ✅ A separação de preocupações (Separation of Concerns) é crítica para sistemas escaláveis
> - ✅ C++ para lógica central, Blueprints para configuração e prototipagem
> - ✅ Integração com GAS via Layered Moves e Gameplay Tags
> - ✅ Motion Matching é essencial para fidelidade visual AAA

</details>

---

## 1. Sumário Executivo: A Mudança de Paradigma na Simulação em Tempo Real

A análise indica que, embora o CMC permaneça uma ferramenta viável para projetos que exigem estrita aderência a comportamentos legados, o consenso entre especialistas AAA favorece agressivamente a adoção da arquitetura orientada a dados do plugin Mover. Esta mudança transcende a sintaxe; trata-se de uma reimaginação fundamental de como o estado de movimento é simulado, replicado e renderizado, abandonando máquinas de estado rígidas em favor de um sistema flexível de MovementModes, LayeredMoves e Transitions, alimentado pelo Network Prediction Plugin (NPP).

---

## 2. A Fundação Legada: Character Movement Component (CMC)

<details>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>🔧 Anatomia de um Monólito</b></summary>

> O CMC é definido por sua estrutura monolítica e herança profunda. Em uma implementação padrão AAA, este componente único é responsável por uma amálgama de responsabilidades críticas: integração física, predição de rede, correção de erros, interpolação visual e condução de animação.
>
> **Integração Física:** O CMC interage diretamente com o UPrimitiveComponent e a cena de física (PhysX em versões anteriores, Chaos na UE5), gerenciando colisões complexas e resolução de penetração.
>
> **Rede e Predição:** Ele implementa uma verificação de timestamps complexa, salvamento de movimentos (Saved Moves) e reconciliação servidor-cliente, garantindo que o jogador local sinta uma resposta instantânea, mesmo em condições de latência.
>
> **Gerenciamento de Estado:** O sistema opera com base em enumerações hard-coded (MOVE_Walking, MOVE_Falling, MOVE_Swimming, etc.), o que cria um acoplamento rígido entre a lógica de transição e a execução do movimento.

</details>

### 2.1 Anatomia de um Monólito

A rigidez deste sistema é sua principal desvantagem técnica. A adição de um novo estado de movimento — como "Correr na Parede" (Wall Run) ou "Deslizar" (Slide) — exige a criação de um modo de movimento personalizado (MOVE_Custom), a substituição da função virtual PhysCustom, e a injeção de lógica na massiva função PerformMovement. Isso frequentemente resulta em hierarquias de herança profundas e frágeis, onde um UAdvancedCharacterMovementComponent herda de UCharacterMovementComponent, criando o que engenheiros de software denominam "diamante da morte" (diamond of death) no design orientado a objetos, dificultando a manutenção e a expansão modular.

### 2.2 O Ciclo de Simulação e Suas Falhas

No CMC, o ciclo de simulação é baseado em ticks e está intrinsecamente entrelaçado com o loop de atualização do ator. O caminho crítico de execução envolve:

1. **ConsumeInputVector:** O componente lê a entrada de controle processada pelo AController.
2. **StartNewPhysics:** Determina qual função física chamar com base no MovementMode atual.
3. **Phys Functions:** Funções monolíticas como PhysWalking executam algoritmos iterativos de resolução de colisão (collide-and-slide).
4. **ServerMove:** O cliente envia o movimento executado para o servidor via RPC (Remote Procedure Call).
5. **ServerCheckClientError:** O servidor re-simula o movimento e compara o resultado. Se o desvio exceder o ClientAuthorativePositionCorrectionThreshold, uma correção autoritativa é enviada, causando o temido "rubber banding" se a lógica não for determinística.

Desenvolvedores AAA têm lutado historicamente com o tratamento de colisões do CMC quando o personagem está estacionário. Análises técnicas apontam que o CMC muitas vezes falha em atualizar colisões com precisão a menos que o pawn esteja se movendo ativamente ou no ar. Isso gera artefatos visuais onde plataformas móveis atravessam jogadores ociosos, exigindo "hacks" de código ou overrides complexos para forçar atualizações de colisão. Esse atrito de desenvolvimento é um dos principais motivadores para a arquitetura de ticking mais robusta do Mover Plugin.

### 2.3 Predição de Rede e "Saved Moves"

A "joia da coroa" do CMC é seu modelo de predição, que utiliza um buffer de estruturas FSavedMove_Character. Quando um cliente simula um quadro, ele salva a entrada e o estado resultante. Se o servidor enviar uma correção, o cliente "reverte" (rollback) para o timestamp da correção e "reproduz" (replay) todos os movimentos salvos subsequentes para restaurar o quadro atual. Embora eficaz, este sistema é notoriamente difícil de estender. Adicionar uma nova variável à predição (exemplo: um valor float de "Stamina" que afeta a velocidade máxima) exige que o engenheiro substitua FSavedMove, AllocateNewMove, GetCompressedFlags e ResolveCompressedFlags. Este processo, carregado de boilerplate, desencoraja a experimentação modular e aumenta o risco de dessincronização (desync) em projetos complexos.

---

## 3. O Padrão Moderno: Mover Plugin (Arquitetura UE 5.7)

A Unreal Engine 5.7 solidifica o Mover Plugin como o sucessor oficial do CMC. É crucial entender que o Mover não é apenas uma atualização incremental; é uma reescrita completa baseada no Network Prediction Plugin (NPP) e na física Chaos, projetada desde o início para desacoplar a lógica dos dados e suportar um fluxo de trabalho modular baseada em componentes.

### 3.1 Arquitetura: Separação de Preocupações (Separation of Concerns)

Em contraste com a arquitetura monolítica do CMC, o Mover emprega uma estrutura altamente desacoplada, composta por quatro pilares primários que definem a metodologia moderna de desenvolvimento de locomoção:

#### 3.1.1 MoverComponent: O Orquestrador

O MoverComponent atua como o hub central que gerencia o tick de simulação e mantém as referências ao backend (seja NPP ou Chaos). Crucialmente, ele não contém lógica de movimento em si. Ele é apenas o contêiner e o executor, delegando o comportamento para os subobjetos modulares. Isso permite que um único componente de ator gerencie, teoricamente, movimentos de um humanoide, de um veículo ou de um projétil, dependendo apenas dos módulos carregados.

#### 3.1.2 Movement Modes: Modularidade Verdadeira

Os Movement Modes são objetos modulares (estendendo UMovementMode) que definem comportamentos específicos, como WalkingMode, FlyingMode ou SwimmingMode. Diferente das chaves baseadas em enum do CMC, estes são classes independentes instanciadas. Isso permite que desenvolvedores adicionem ou removam capacidades de movimento em tempo de execução. Por exemplo, um personagem que adquire um "Jetpack" pode simplesmente adicionar o JetpackMode à sua lista de modos disponíveis, sem necessidade de alterar a classe base do personagem.

#### 3.1.3 Layered Moves: A Evolução do Root Motion

Um conceito revolucionário na UE 5.7 é o de Layered Moves, que substitui e expande a funcionalidade dos antigos "Root Motion Sources". Layered Moves são conjuntos de instruções aditivas (ex: "Aplicar Empurrão", "Deslizar", "Vault") que se sobrepõem ao modo de movimento base. Eles gerenciam forças temporárias ou mudanças de estado sem exigir uma troca completa de modo.

**Mecanismo:** Diferente de uma simples adição de vetor de velocidade, um Layered Move pode conter lógica complexa, como "mover em direção a um alvo com uma curva de velocidade específica" ou "aplicar uma força de repulsão baseada na distância".

**Simultaneidade:** Múltiplos Layered Moves podem estar ativos simultaneamente (ex: um personagem sendo empurrado por uma explosão enquanto executa uma esquiva). O sistema resolve essas forças concorrentes de forma determinística.

#### 3.1.4 Transitions: Lógica de Mudança de Estado

As Transitions são blocos de lógica dedicados que governam a troca entre modos (ex: GroundToAirTransition para pular). Isso separa a verificação "devo mudar de estado?" da lógica "como me comporto neste estado?". Essa separação limpa o código de Update dos modos, tornando-os mais leves e focados apenas na execução da física.

### 3.2 O Ciclo de Simulação: ProduceInput vs. OnSimulationTick

O Mover Plugin padroniza o ciclo de simulação em um modelo estrito de entrada-processamento-saída, essencial para garantir a consistência do rollback networking.

#### 3.2.1 Produção de Entrada (Input Intent)

Os padrões de implementação AAA favorecem agora o paradigma de Input Intent (Intenção de Entrada). Em vez de modificar diretamente a velocidade ou a aceleração, o controlador do jogador gera um FMoverInputCmdContext. Esta estrutura contém todas as entradas necessárias para um quadro (botões, sticks analógicos, ângulos de visão).

**Padrão C++:** Desenvolvedores implementam a interface IMoverInputProducerInterface no Pawn ou em um componente de entrada dedicado. A função ProduceInput_Implementation popula a estrutura de comando, garantindo que a entrada seja capturada antes da simulação física.

**Padrão Blueprint:** Embora possível, equipes AAA raramente realizam a produção de entrada bruta em Blueprint devido à verbosidade e ao custo de despacho. A prática recomendada é expor structs C++ para Blueprints para lógica de alto nível, mantendo a captura de input nativa para eficiência.

#### 3.2.2 O Movement Mixer: Resolvendo Conflitos

Uma inovação chave na UE 5.7 é o Movement Mixer. No CMC, combinar forças (ex: andar para frente enquanto é empurrado) exigia acumulação manual de vetores na variável Velocity. O Mover formaliza isso com o MovementMixer, que agrega a saída do MovementMode ativo e de todos os LayeredMoves ativos.

**Insight de Especialista:** O Mixer resolve o problema clássico de "forças combatentes", onde uma montagem de root motion poderia sobrescrever um impulso físico. O Mixer avalia prioridades e pesos de mistura, permitindo que um designer especifique, por exemplo, que um "Knockback" (Layered Move) deve sobrescrever completamente a entrada de "Caminhada", mas misturar-se aditivamente com a "Gravidade".

### 3.3 Backend: Network Prediction Plugin (NPP) e Física Assíncrona

O Mover utiliza o Network Prediction Plugin (NPP), que abstrai o loop de rollback/resimulation. Isso significa que os desenvolvedores não precisam mais escrever manualmente RPCs como ServerMove. Em vez disso, define-se o Sync State (dados a serem replicados, como Posição, Velocidade, GameplayTags) e o Auxiliary State (dados apenas locais). O NPP gerencia a transmissão, interpolação e correção automaticamente.

**Performance e Física Assíncrona:** A integração com o Chaos Physics permite que o Mover, em configurações avançadas, execute na thread de física, utilizando Async Physics. Isso desacopla a taxa de simulação de gameplay da taxa de quadros de renderização. Em jogos competitivos de alta fidelidade (shooters táticos), isso é crucial para garantir que a consistência do movimento e das colisões não seja afetada por quedas de FPS causadas por renderização pesada (como geometrias Nanite complexas).

### 3.4 Tabela Comparativa de Recursos: CMC vs. Mover

| Recurso | CharacterMovementComponent (CMC) | Mover Plugin (Mover 2.0 / UE 5.7) |
|---------|----------------------------------|-----------------------------------|
| **Arquitetura** | Monolítica (Baseada em Herança Profunda) | Modular (Componente/Composição) |
| **Networking** | Hard-coded FSavedMove / ServerMove RPCs | Network Prediction Plugin (Rollback Genérico) |
| **Extensibilidade** | Baixa (Requer alterações na engine ou overrides) | Alta (Adicionar/Remover Modos e Layered Moves) |
| **Física** | PhysX/Chaos (Vinculado ao Game Tick) | Chaos (Suporta Async Physics) |
| **Root Motion** | Root Motion Sources (Complexo de misturar) | Layered Moves (Empilháveis, misturáveis) |
| **Representação** | Assume Cápsula + Skeletal Mesh Vertical | Agnóstico (Pode mover qualquer Ator/Primitiva) |
| **Dados de Estado** | Enums Hard-coded (MOVE_Walking) | Gameplay Tags & Structs Dinâmicas |
| **Integração IA** | NavWalking integrado (acoplado) | Modular via Mover Integrations (NavMover) |

---

## 4. C++ vs. Blueprints: A Metodologia Híbrida AAA

A eterna discussão entre C++ e Blueprints é resolvida no domínio da locomoção de alto desempenho através de uma metodologia híbrida estrita: **C++ para Arquitetura e Simulação; Blueprints para Configuração e Prototipagem.**

### 4.1 O Abismo de Performance na Simulação

O código de movimento é executado a cada tick (e múltiplas vezes por tick durante a re-simulação de rede em caso de correções). Uma implementação de movimento inteiramente em Blueprint introduz uma sobrecarga significativa de CPU devido aos custos de despacho da Máquina Virtual (VM).

**Análise de Dados:** O profiling com ferramentas como Unreal Insights revela que executar matemática vetorial complexa e queries de colisão (raycasts/sweeps) em Blueprint durante um loop de re-simulação (que pode rodar 10 a 20 vezes em um único quadro durante um pico de latência) causa picos mensuráveis no tempo de quadro (Frame Time).

**Recomendação:** A lógica central de OnSimulationTick e OnGenerateMove deve ser escrita em C++ nativo para garantir que o budget de CPU seja respeitado, especialmente em consoles.

### 4.2 O Padrão "Silver Bullet" (Bala de Prata)

Estúdios AAA utilizam um padrão de design frequentemente chamado de "Silver Bullet" ou "Base Nativa, Folha de Designer":

1. **Lógica Central (C++):** A lógica do UMovementMode (ex: UWallRunMode) é escrita inteiramente em C++. Parâmetros ajustáveis (Velocidade, Atrito, Ângulo de Adesão à Parede) são expostos como variáveis UPROPERTY(EditDefaultsOnly, BlueprintReadWrite).

2. **Exposição de Estado (C++):** Mudanças críticas de estado (ex: entrar/sair de um modo) são transmitidas via Delegates ou Gameplay Tags, permitindo que sistemas externos reajam sem conhecer a lógica interna.

3. **Configuração (Blueprint):** Designers criam classes filhas em Blueprint dos modos C++ (ex: BP_HeavyWallRun, BP_AgileWallRun) apenas para ajustar os valores padrão e conectar efeitos visuais (VFX/SFX). Eles não escrevem a matemática de simulação em nós.

### 4.3 Blueprint-able Layered Moves: A Exceção Útil

A Unreal Engine 5.7 introduziu suporte para Layered Moves criáveis em Blueprint, separando a lógica dos dados. Isso permite que um Technical Designer prototipe um movimento de "Dash" inteiramente em Blueprint. No entanto, para o produto final (Shipping), a prática recomendada é converter essas estruturas para structs C++ (FLayeredMove) para otimização de largura de banda de rede e performance de serialização.

---

## 5. Integração com Gameplay Ability System (GAS)

O Gameplay Ability System (GAS) tornou-se o padrão da indústria para gerenciar lógica de jogo, atributos e cooldowns na UE5. A integração do GAS com o Mover é filosoficamente mais alinhada do que com o CMC devido à natureza modular de ambos, mas exige padrões arquiteturais específicos para evitar conflitos de predição.

### 5.1 O Conflito de Predições e a Solução via Layered Moves

Tanto o GAS quanto o Mover tentam prever o futuro. O GAS prevê mudanças de Atributos (ex: consumo de Mana), enquanto o Mover prevê transformações físicas.

**Desafio:** Se uma Habilidade aplica uma força de velocidade (ex: "Dash"), e o GAS dispara o efeito visual imediatamente, mas o Mover reverte a simulação física devido a uma correção de rede, ocorre uma dessincronização visual-física.

**Solução AAA:** O padrão de ouro é utilizar Layered Moves como Payloads de Habilidade. Em vez de uma GameplayAbility definir diretamente Actor->Velocity, a Habilidade aplica um GameplayEffect ou executa uma Task que concede um Layered Move (ex: FLayeredMove_RadialImpulse) ao MoverComponent. O Mover então simula esse impulso durante seu tick, garantindo que o movimento seja previsto, simulado e reconciliado corretamente pelo NPP, mantendo a integridade do rollback.

### 5.2 Gameplay Tags como Ponte de Estado

As Gameplay Tags funcionam como a "lingua franca" entre o GAS e o Mover, desacoplando os sistemas.

**Tags em Modos de Movimento:** O Mover 5.7 permite que MovementModes possuam tags associadas (ex: Movement.Mode.Flying). O GAS utiliza essas tags para bloquear ou permitir habilidades (ex: "Não é possível lançar 'Terremoto' enquanto a tag Movement.Mode.Flying estiver ativa").

**Sincronização de Estado:** O MoverComponent sincroniza essas tags automaticamente. Uma GameplayAbility pode escutar a adição/remoção de uma tag para disparar animações ou efeitos, sem precisar consultar diretamente a classe de movimento.

### 5.3 Vinculação de Entrada (Input Binding)

Em projetos de referência como o Lyra, a entrada do jogador não é vinculada diretamente a funções de movimento. Em vez disso, a entrada dispara Gameplay Abilities, que por sua vez passam a intenção para o sistema de movimento.

**Mecanismo:** A UGameplayAbility para "Sprint" não altera a MaxWalkSpeed diretamente. Ela adiciona uma tag "Sprinting". O modo WalkingMode do Mover verifica a presença dessa tag no C++ durante o tick de simulação e aplica um multiplicador de velocidade. Isso garante que a alteração de velocidade faça parte do estado de simulação previsto e replicado.

---

## 6. Animação Avançada: Motion Matching e Trajetória

A sensação de "next-gen" na movimentação não advém apenas da física correta, mas de como a animação se conforma a essa física. A Unreal Engine 5.7 alavanca o Motion Matching (via plugin Pose Search) para substituir as complexas e rígidas State Machines de animação.

### 6.1 Predição de Trajetória (Trajectory Prediction)

O Motion Matching depende fundamentalmente de uma Trajetória: um caminho que representa o movimento passado do personagem e uma predição do movimento futuro.

**O Componente:** O UCharacterMovementTrajectoryComponent é a ferramenta padrão. Ele grava o histórico e projeta o futuro.

**Lógica de Predição:**

- **Básica:** Extrapolação linear baseada na Velocidade e Aceleração atuais.
- **Avançada (AAA):** Predição baseada em Input Intent. O componente de trajetória lê a intenção de entrada do Mover para curvar o caminho previsto antes que a simulação física mova o personagem. Isso permite que o sistema de animação selecione um quadro de animação onde o personagem inclina o corpo para a curva milissegundos antes de virar fisicamente, criando uma sensação de peso e responsividade inigualável.

### 6.2 Distance Matching e Stride Warping

O exemplo do Lyra demonstra que a trajetória isolada é insuficiente. Técnicas complementares são essenciais:

**Distance Matching:** Sincroniza a taxa de reprodução da animação com a distância até um ponto alvo (ex: um marcador de parada ou pivot). Isso elimina o "deslizamento" (foot sliding) durante paradas bruscas.

**Stride Warping:** Modifica proceduralmente a transformação dos ossos das pernas para ajustar o comprimento da passada à velocidade real da cápsula.

**Integração:** O Mover facilita isso ao fornecer dados estáveis de velocidade e aceleração através do SyncState, que os AnimBlueprints acessam via interfaces thread-safe (BlueprintThreadSafeUpdateAnimation), garantindo que a animação possa rodar em worker threads sem travar o Game Thread.

---

## 7. Estudos de Caso e Referências de Mercado

A teoria ganha vida na análise de implementações reais. Três projetos definem o estado da arte na UE 5.7:

### 7.1 Estudo de Caso: Project Titan (Mover em Produção)

Project Titan, uma demonstração técnica interna da Epic Games, serve como a referência definitiva para o Mover em um contexto de mundo aberto massivo.

**Implementação:** O Titan utiliza o Mover para gerenciar uma vasta gama de modos (Travessia, Combate, Interação com Veículos) em um mapa de 8x8km.

**Insight Chave:** O projeto demonstra o uso extensivo do Mover Integrations, um plugin que une o Mover a outros sistemas como IA e Navegação. Ele utiliza o modo NavWalking para projetar o movimento na NavMesh, garantindo que agentes de IA respeitem as mesmas restrições físicas dos jogadores, algo que era difícil de unificar no CMC.

**Estrutura de Dados:** O Titan organiza dados de movimento em "Traits" ou "Fragmentos", permitindo que diferentes personagens (Jogador vs. NPC) compartilhem a lógica de movimento enquanto carregam payloads de dados de estado diferentes, otimizando a memória.

### 7.2 Estudo de Caso: Project Borealis (Física Personalizada)

O Project Borealis (uma sequela feita por fãs de Half-Life 2) rejeitou o CMC padrão em favor de uma arquitetura personalizada (frequentemente citada ao lado do plugin General Movement Component - GMC).

**Raciocínio:** A necessidade de comportamentos físicos específicos da Source Engine (como air strafing e mecânicas de surf) exigia um controle de baixo nível sobre a etapa de integração de velocidade, o que era excessivamente complexo de implementar no CMC sem reescrever a engine.

**Relevância para o Mover:** O Mover 2.0 permite esse nível de personalização nativamente. A mecânica de "Surf", que exige projetar a velocidade em um plano definido pela normal da superfície de colisão, pode ser implementada como um único LayeredMove reutilizável ou um MovementMode específico no Mover, eliminando a necessidade de reescritas totais do sistema.

### 7.3 Estudo de Caso: Lyra Starter Game (O Benchmark Híbrido)

O Lyra representa a "melhor prática atual" utilizando um CMC modificado, embora esteja em transição conceitual para o Mover.

**Arquitetura de Animação:** O Lyra utiliza Linked Anim Layers e funções de atualização Thread Safe. Isso separa a lógica de "Locomoção" (pés no chão) da lógica de "Combate" (mira do tronco superior).

**Arquitetura de Entrada:** Os InputTriggers do Lyra utilizam o sistema Enhanced Input para alimentar um LyraInputComponent. Este componente normaliza a entrada em um formato genérico que tanto o CMC quanto, potencialmente, o Mover podem consumir, provando que a abstração da entrada é a chave para preparar o código para o futuro.

---

## 8. Expandibilidade e Modularidade: Melhores Práticas para AAA

Para garantir que um sistema de movimento seja expansível (pronto para DLCs, modding) e modular, especialistas aderem ao Padrão de Ação Orientado a Componentes.

### 8.1 Modos de Movimento Modulares

Em vez de um gigantesco switch statement dentro de uma função Phys*, cada comportamento de movimento distinto deve ser sua própria classe encapsulada.

**Exemplo Prático:** Uma habilidade de "Jetpack" não deve ser uma variável booleana na classe principal do personagem. Ela deve ser um UJetpackMovementMode distribuído em um Game Feature Plugin separado. Quando o jogador equipa o item Jetpack, a Game Feature é ativada, e o Modo é registrado dinamicamente no MoverComponent. Isso mantém o código base do personagem limpo e agnóstico às habilidades.

### 8.2 Parâmetros Orientados a Dados (Data-Driven Design)

Valores hard-coded (ex: JumpZ = 600) são estritamente proibidos em produções modernas.

**Curve Assets:** Aceleração, atrito e frenagem devem ser definidos por ativos UCurveFloat, permitindo variações não-lineares baseadas na velocidade atual ou no ângulo da encosta.

**Data Assets:** Um UMovementDataAsset deve conter todos os "botões de ajuste" (tuning knobs). Isso permite que designers troquem a sensação de "Armadura Pesada" vs. "Armadura Leve" simplesmente trocando o ponteiro do Data Asset no componente, sem recompilação de código.

### 8.3 Otimização de Rollback de Rede

A expandibilidade muitas vezes prejudica a performance de rede. Para mitigar isso em sistemas baseados no Mover e NPP:

**Herança de Structs:** Utilize herança estrita de structs para o FSyncState. Não adicione variáveis replicadas a menos que sejam absolutamente necessárias para a simulação física. Variáveis puramente visuais (ex: cor do propulsor) devem ser derivadas localmente ou passadas via Unreliable RPCs ou Gameplay Cues, fora do loop de predição.

**Quantização:** Sempre quantize entradas de ponto flutuante (ex: envie View Yaw como um uint16 ou byte em vez de um float completo) para economizar largura de banda durante o tick de alta frequência.

---

## 9. Roteiro Futuro: O Caminho para a Produção (UE 5.7+)

Conforme o roteiro da Unreal Engine 5.7, o Mover está em transição de "Experimental" para "Production Ready" (Pronto para Produção).

### 9.1 Maturidade do Ecossistema

Recursos como Nanite Assembly e MegaLights na versão 5.7 permitem mundos muito mais densos. O suporte a Async Physics do Mover é crucial aqui, pois garante que a simulação de movimento não se degrade mesmo se a render thread estiver pesada com geometria Nanite complexa. A capacidade de simular física independentemente da taxa de quadros visual é um requisito para jogos competitivos modernos.

### 9.2 Depreciação do CMC

A Epic Games declarou que suportará o CMC por um futuro previsível, dado o legado massivo. No entanto, novos recursos de engine (como simulação multi-thread complexa e integração profunda com Chaos) priorizarão o Mover. Estúdios AAA iniciando o desenvolvimento no final de 2025 são fortemente aconselhados a adotar o Mover agora para evitar dívida técnica futura.

---

## 10. Conclusão e Guia de Implementação

A transição para os sistemas de movimento da Unreal Engine 5.7 exige uma mudança de mentalidade: do gerenciamento monolítico baseado em herança para o fluxo de estado baseado em composição.

### Recomendações Finais para o Especialista

1. **Adote o Mover:** Para qualquer novo projeto, especialmente aqueles que exigem locomoção personalizada (veículos, gravidade zero, parkour), use o plugin Mover. A curva de aprendizado é mais íngreme, mas a dívida técnica é significativamente menor do que tentar "hackear" o CMC.

2. **Domine o NPP:** A compreensão do Network Prediction Plugin é mandatória. Foque no loop ProduceInput -> SimulationTick -> FinalizeFrame.

3. **Alavanque o GAS:** Use Gameplay Abilities para conduzir estados do Mover via Tags e Layered Moves. Não permita que Habilidades conduzam transformações diretamente.

4. **Invista em Motion Matching:** Utilize o CharacterMovementTrajectoryComponent e Pose Search para atingir fidelidade AAA. A era dos Blend Spaces simples para locomoção complexa está terminando.

Ao aderir a estas metodologias, utilizando a arquitetura modular do plugin Mover e aplicando estritamente a separação entre lógica C++ e configuração Blueprint, os desenvolvedores podem construir sistemas de movimento que não são apenas "modernos", mas fundamentais para a próxima geração de experiências interativas na Unreal Engine 5.7.

---

## Apêndice Técnico Detalhado: Comparação de Funções Centrais

| Funcionalidade | CMC (UCharacterMovementComponent) | Mover (UMoverComponent) |
|----------------|-----------------------------------|-------------------------|
| **Tratamento de Entrada** | ConsumeInputVector() chamado no TickComponent. | Implementação da interface ProduceInput() gera FInputCmd. |
| **Loop de Simulação** | PerformMovement() chama StartNewPhysics() que comuta via Enum. | OnSimulationTick() chama MovementMixer, que agrega o MovementMode ativo e LayeredMoves. |
| **Física Personalizada** | Substituir PhysCustom() e PerformAirControlForPathFollowing(). | Criar nova classe UMovementMode; implementar OnGenerateMove() e OnSimulationTick(). |
| **Networking** | ServerMove(), ServerMoveOld(), ClientAckGoodMove(). | NPP lida com NetSerialize de FSyncState. A lógica é compartilhada; sem RPCs explícitos para dados de movimento. |
| **Extensões** | Subclassificação do Componente (Herança). | Adicionar objetos LayeredMove ou MovementModifier à pilha ativa (Composição). |
| **Debug** | p.VisualizeMovement, showdebug CHAR. | Mover.Debug.Trajectory, Mover.Debug.LayeredMoves. |

---

## Referências e Links Úteis

### Documentação Oficial

- [Mover in Unreal Engine - Epic Games Developers](https://dev.epicgames.com/documentation/en-us/unreal-engine/mover-in-unreal-engine)
- [Mover Features and Concepts in Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine/mover-features-and-concepts-in-unreal-engine)
- [Comparing Mover and Character Movement Component in Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine/comparing-mover-and-character-movement-component-in-unreal-engine)
- [Unreal Engine 5.7 Release Notes](https://dev.epicgames.com/documentation/en-us/unreal-engine/unreal-engine-5-7-release-notes)

### Vídeos e Tutoriais

- [An Introduction to the Mover Plugin | Unreal Fest 2024 - YouTube](https://www.youtube.com/watch?v=...)
- [Motion Matching in Unreal Engine 5.4](https://www.youtube.com/watch?v=...)
- [Embracing Motion Matching: Using a Little to Get a Lot | Unreal Fest Bali 2025](https://www.youtube.com/watch?v=...)

### Projetos de Referência

- **Project Titan** - Demonstração técnica da Epic Games
- **Project Borealis** - Implementação de física personalizada
- **Lyra Starter Game** - Benchmark híbrido CMC/Mover

---

**Data de Criação:** 2025-01-25  
**Versão:** 1.0  
**Autor:** Análise Técnica Baseada em Especialistas AAA


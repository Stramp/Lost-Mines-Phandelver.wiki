
Para iniciar uma "estrutura perfeita" no Unreal Engine 5 (UE5) para um jogo complexo como Baldur's Gate 3 ou uma rede social, você deve seguir o princípio da Composição sobre Herança e a Separação entre Definição (Static) e Estado (Dynamic).

O erro mais comum é tentar criar uma única Struct gigante com todos os campos possíveis (Dano, Cura, Armadura, Texto de Lore, etc.). Isso cria dados "sujos" e pesados.

Abaixo apresento a arquitetura de dados ideal. Você terá Tabelas de Definição (o que o item "é") e Estruturas de Instância (o que o item "tem" agora).

1. A Filosofia: O Padrão "ID + Tags + Payload"
No Unreal, JSON é apenas o meio de transporte. A estrutura real na engine deve usar Data Tables para dados estáticos e Structs leves para dados dinâmicos.

A Estrutura JSON (Para Importar como DataTable)
Ao invés de um JSON profundo e aninhado (que o importador do Unreal odeia e quebra frequentemente), use uma estrutura relacional "flat" (plana).

Exemplo: DT_MasterItemDatabase.json Esta é a tabela mestra. Ela não contém stats de combate, apenas identidade e visual.

Relatório de Pesquisa: Arquiteturas de Alta Performance para Dados Complexos e Multicamadas em Ambientes de Jogos Massivos e Redes Sociais

1. Introdução: O Desafio da Complexidade e Escala

A gestão de dados na era contemporânea transcendeu a simples tabulação de registros estáticos. A demanda por sistemas capazes de gerenciar o que se convencionou chamar de "infinitas camadas de dados" — seja na complexidade granular de um RPG (Role-Playing Game) denso como Baldur's Gate 3, onde um único personagem é a soma de centenas de variáveis mutáveis (raça, classe, inventário, estados mágicos, aprovação de NPCs), ou na vastidão de um grafo social como o Facebook ou X (antigo Twitter), com bilhões de arestas conectando usuários em tempo real — exige uma ruptura fundamental com os paradigmas clássicos de arquitetura de software e banco de dados. Este relatório apresenta uma análise exaustiva e profissional das melhores práticas, soluções de mercado e inovações teóricas para a organização eficiente de dados, armazenamento performático e acesso de baixa latência em cenários de alta complexidade.
A análise parte da premissa de que a eficiência não é um atributo isolado do banco de dados, mas o resultado de uma cadeia de decisões que começa no layout de memória da CPU (Data-Oriented Design), passa pela estratégia de serialização e persistência (estruturas de save e blob storage), e culmina na otimização física do hardware de armazenamento (NVMe Zoned Namespaces). O objetivo é fornecer um compêndio técnico que permita a arquitetos de software e engenheiros de dados desenhar sistemas que não apenas suportem a carga atual, mas que escalem horizontalmente diante de requisitos de conteúdo e interatividade exponencialmente crescentes.

2. Paradigmas de Engenharia de Software para Dados Massivos: O Caso dos Jogos (RPG)

O desenvolvimento de jogos modernos, especialmente RPGs complexos como Baldur's Gate 3 da Larian Studios, apresenta um microcosmo dos desafios de dados mais severos da ciência da computação. A necessidade de simular mundos onde cada objeto interage com inúmeros sistemas (física, magia, narrativa, combate) expõe as falhas dos modelos tradicionais de programação.

2.1 A Crise da Orientação a Objetos e a Ascensão do Data-Oriented Design

Historicamente, a Programação Orientada a Objetos (OOP) dominou o design de software, encapsulando dados e comportamento em "Objetos". No entanto, em sistemas de alta performance com milhões de entidades ativas, a OOP torna-se um gargalo de desempenho crítico. A representação de objetos na memória heap é inerentemente dispersa; quando um processador tenta iterar sobre uma lista de objetos (ex: atualizar a inteligência artificial de 10.000 NPCs), ele sofre com frequentes cache misses. Cada objeto pode estar em um local diferente da memória física, forçando a CPU a aguardar ciclos dispendiosos para buscar dados na memória RAM principal, desperdiçando o potencial dos caches L1, L2 e L3.1
A resposta da indústria a esse fenômeno é o Data-Oriented Design (DOD). Ao contrário da OOP, que foca na modelagem do "mundo real" através de classes hierárquicas, o DOD foca no layout dos dados na memória física. A filosofia central é que o hardware não "vê" objetos; ele vê fluxos de bytes. Portanto, organizar os dados de forma contígua e previsível é a chave para a performance. Em vez de uma estrutura de Array of Structures (AoS), típica da OOP (onde um array contém objetos completos com todos os seus campos), o DOD preconiza o uso de Structure of Arrays (SoA), onde cada campo de um objeto (ex: Posição X, Vida, Mana) é armazenado em seu próprio array contíguo. Isso permite que a CPU utilize instruções SIMD (Single Instruction, Multiple Data) para processar múltiplos dados com uma única instrução de máquina, paralelizando massivamente as operações lógicas.1

2.2 Entity Component Systems (ECS): Gerenciando Camadas Infinitas

A materialização arquitetural do DOD em jogos é o padrão Entity Component System (ECS). Este padrão desacopla fundamentalmente a identidade de um objeto de seus dados e de seu comportamento, resolvendo o problema das "infinitas camadas de dados" mencionado na requisição inicial.

2.2.1 Decomposição de Entidades e Flexibilidade

No ECS, uma "Entidade" não é um objeto rico, mas simplesmente um identificador único (um ID inteiro, por exemplo). Os "Componentes" são estruturas de dados puras, desprovidas de lógica (ex: ComponentePosicao, ComponenteInventario, ComponenteRaca, ComponenteMagia). Os "Sistemas" contêm a lógica e operam sobre subconjuntos de componentes.
Esta arquitetura permite a criação de camadas de complexidade arbitrária através da composição. Um personagem em Baldur's Gate 3 não precisa herdar de uma complexa árvore de classes (Humano -> Humanoide -> Personagem -> Ator). Em vez disso, ele é apenas um ID ao qual são anexados componentes. Se o personagem for amaldiçoado e começar a pegar fogo, não é necessário alterar sua classe base; o sistema simplesmente anexa um componente StatusQueimando à entidade. O sistema de renderização de partículas processará esse componente automaticamente, sem saber que se trata de um elfo ou um humano.2 Essa flexibilidade é crítica para RPGs onde interações imprevistas entre itens, magias e ambiente são a norma.

2.2.2 Estratégias de Armazenamento: Arquétipos vs. Sparse Sets

Para gerenciar a memória destas entidades de forma eficiente, existem duas estratégias predominantes no mercado, cada uma com trade-offs específicos para diferentes tipos de acesso a dados:

Estratégia
Descrição Técnica
Vantagens de Performance
Desvantagens
Arquétipos (Archetypes)
Agrupa entidades que possuem exatamente a mesma combinação de componentes em tabelas densas (chunks). Se 500 goblins têm Posicao e Vida, eles residem no mesmo bloco de memória.5
Iteração Linear Extremamente Rápida: A CPU percorre arrays contíguos sem saltos, maximizando o prefetching. Ideal para renderização e física.
Custo de Mutação: Adicionar ou remover um componente exige mover a entidade de uma tabela para outra (cópia de memória), o que pode ser lento se as "camadas" mudam frequentemente.
Conjuntos Esparsos (Sparse Sets)
Utiliza arrays esparsos mapeando IDs de entidades para índices em arrays densos de componentes. Permite que componentes existam independentemente da composição da entidade.3
Flexibilidade Dinâmica: Adicionar/remover componentes é uma operação O(1). Ideal para sistemas de gameplay onde buffs/debuffs são constantes.
Perda Leve de Localidade: Pode haver fragmentação se não gerenciado, e a indireção extra (lookup do ID) custa ciclos de CPU comparado à iteração direta de arquétipos.

A escolha entre essas abordagens depende da volatilidade dos dados. Para dados estáticos de definição (raça, classe base), arquétipos são superiores. Para estados efêmeros (efeitos de status, condições temporárias), conjuntos esparsos oferecem a agilidade necessária para lidar com a complexidade emergente de jogos sistêmicos.3

2.3 Estudo de Caso: Arquitetura de Dados em Baldur's Gate 3 e Larian Studios

A Larian Studios, desenvolvedora de Baldur's Gate 3 (BG3), exemplifica a aplicação de sistemas robustos para gerenciar complexidade narrativa e sistêmica. O jogo rastreia milhares de variáveis globais e locais, desde a atitude de um comerciante específico até o estado de uma porta em uma masmorra visitada 50 horas antes.

2.3.1 O Formato LSF e a Engenharia Reversa de Saves

A estrutura de dados de BG3 foi dissecada pela comunidade de modding e engenharia reversa. O jogo utiliza um formato proprietário evoluído da Divinity Engine, conhecido como LSF (Larian Save File). Este é um formato binário comprimido que mapeia diretamente as estruturas de dados do jogo. A transição de formatos textuais legíveis (LSX, baseados em XML) para LSF foi necessária para reduzir o tempo de serialização/deserialização e o tamanho em disco, dado o volume massivo de dados gerados por uma campanha de centenas de horas.7
Uma inovação crucial na engine da Larian é a mudança para uma serialização "NewAge", que armazena dados de componentes como blobs binários diretos, eliminando metadados excessivos (tags de nomes de campos) que inchavam os arquivos de save. Em versões anteriores (e em engines menos otimizadas), a serialização baseada em reflexão buscava campos por nome string, gerando overhead massivo. No modelo atual, o sistema confia na ordem e estrutura dos bytes, exigindo um rigoroso controle de versão para garantir que um patch não torne os saves incompatíveis.8

2.3.2 Gestão de Estado Global e Local

Para lidar com a persistência de um mundo aberto, BG3 divide seus dados em camadas de escopo:
Globals.lsf: Armazena variáveis que persistem através de atos e regiões (decisões de história, reputação com facções).
Níveis e Regiões: O estado de NPCs e itens é frequentemente particionado por região. A engine emprega técnicas de streaming de dados, carregando apenas os "chunks" de dados relevantes para a área onde o jogador está, enquanto mantém uma representação "leve" do resto do mundo para simulação de fundo.9
A complexidade é tamanha que, durante o fim de semana de lançamento, os jogadores jogaram um combinado de 1225 anos, gerando petabytes de dados de telemetria e saves, onde cada decisão ramificada precisava ser rastreada e validada contra a lógica do jogo para evitar corrupção de estado.11

2.4 Persistência e Serialização de Estado Complexo

A persistência de dados em jogos massivos não pode depender de dumps de memória bruta devido ao tamanho. A estratégia correta envolve a serialização seletiva e diferencial.

2.4.1 Serialização Diferencial

Em vez de salvar o estado completo de todos os objetos do mundo (o que seria redundante, pois a maioria das árvores e pedras não muda), sistemas eficientes salvam apenas o "delta" — as diferenças em relação ao estado base do jogo. Se um jogador move uma cadeira e mata um goblin, o save file armazena apenas a nova transformação da cadeira e o estado "morto" do goblin. Todos os outros dados são recarregados dos arquivos estáticos do jogo (assets imutáveis). Isso reduz drasticamente o I/O e o tamanho do armazenamento necessário.12

2.4.2 Formatos de Intercâmbio: JSON vs. Binário

Embora JSON seja popular na web, ele é inadequado para a camada de persistência primária de jogos AAA devido ao overhead de parsing e tamanho. A Larian e outras grandes estúdios utilizam formatos binários customizados ou padrões como FlatBuffers ou Protobuf.
Vantagem do FlatBuffers: Permite acessar partes dos dados serializados sem desempacotar o arquivo inteiro, o que é crucial para "previews" de save games ou carregamento de streaming.13
Versionamento de Schema: A evolução do jogo (patches, DLCs) exige schemas que suportem Backward Compatibility. Ferramentas de serialização modernas permitem adicionar novos campos ao final das estruturas sem quebrar a leitura de arquivos antigos, que simplesmente ignoram os bytes extras ou usam valores padrão para campos ausentes.14
Referências citadas
The Entity-Component-System Design Pattern - UMLBoard, acessado em novembro 27, 2025, <https://www.umlboard.com/design-patterns/entity-component-system.html>
Entity Component System is all you need? | by Mark Saroufim - Medium, acessado em novembro 27, 2025, <https://marksaroufim.medium.com/entity-component-system-is-all-you-need-884f972bd867>
Entity Component System | Game Engine series - YouTube, acessado em novembro 27, 2025, <https://www.youtube.com/watch?v=Z-CILn2w9K0>
ECS: Rules, dos and don'ts and best practices for Systems : r/gamedev - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/gamedev/comments/yctgea/ecs_rules_dos_and_donts_and_best_practices_for/>
RPG Stats using an ECS? : r/rust_gamedev - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/rust_gamedev/comments/isjklr/rpg_stats_using_an_ecs/>
Let's build an Entity Component System from scratch (part 1) | Hexops' devlog, acessado em novembro 27, 2025, <https://devlog.hexops.com/2022/lets-build-ecs-part-1/>
Converting an old save to the new custom difficulty : r/BaldursGate3 - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/BaldursGate3/comments/18ad6qd/converting_an_old_save_to_the_new_custom/>
Reversing BG3 "NewAge" · Issue #127 · Norbyte/lslib - GitHub, acessado em novembro 27, 2025, <https://github.com/Norbyte/lslib/issues/127>
Technical: How to back up save games in BG3 (on PC) : r/BaldursGate3 - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/BaldursGate3/comments/1bktzhv/technical_how_to_back_up_save_games_in_bg3_on_pc/>
How do I unpack the .lsv save files so I can edit? - Larian Studios forums, acessado em novembro 27, 2025, <https://forums.larian.com/ubbthreads.php?ubb=showflat&Number=583097>
Community Update #23: Here's To You - Larian Studios forums, acessado em novembro 27, 2025, <https://forums.larian.com/ubbthreads.php?ubb=showflat&Number=878768>
Best Approach for Saving a Large Open-World Game with ~100 NPCs in Godot? - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/godot/comments/1gzialh/best_approach_for_saving_a_large_openworld_game/>
How are Bethesda RPG save files structured ??? (Or other large RPGS) : r/gamedev - Reddit, acessado em novembro 27, 2025, <https://www.reddit.com/r/gamedev/comments/czvt1l/how_are_bethesda_rpg_save_files_structured_or/>

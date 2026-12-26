# Echo of Crystal

**Echo of Crystal** é um jogo 2D de ação no estilo Boss Fight, com perspectiva Top-down e arte em pixel art, desenvolvido individualmente durante a **NoneJam 13**, cujo tema foi *Efeito Borboleta / Reação em Cadeia*.

O projeto foi desenvolvido em um período de **9 dias**, abrangendo todas as etapas de criação: Game Design, programação, arte e documentação.

## Sobre o jogo

Você é um guerreiro que chega à arena para enfrentar uma criatura aparentemente responsável por todo o caos.

Durante o combate, o chefe libera fragmentos de cristais que podem ser coletados pelo jogador. Esses fragmentos aumentam seu poder de ataque, tornando a batalha mais fácil. Entretanto, essa vantagem possui um preço.

Ao acumular fragmentos suficientes, derrotar o chefe e decidir absorver seu cristal, o guerreiro acaba se transformando na própria criatura que enfrentou. Um novo guerreiro chega à arena, dando início a outro ciclo.

A proposta é colocar o jogador diante de uma escolha: continuar alimentando o ciclo de ganância ou tentar mudar seu destino.

## O tema da Game Jam

O tema *Efeito Borboleta / Reação em Cadeia* foi incorporado à narrativa e às mecânicas do jogo.

Pequenas decisões durante o combate podem desencadear consequências muito maiores do que o jogador imagina. Coletar fragmentos parece uma escolha vantajosa no início, mas pode determinar o destino do protagonista e perpetuar o ciclo.

A ideia central é mostrar como escolhas individuais podem provocar consequências que se estendem muito além do momento em que foram tomadas.

## Gameplay

O jogo apresenta um combate contra um chefe com diferentes padrões de ataque e mecânicas que interagem entre si.

Entre os principais elementos estão:

- **Combate corpo a corpo:** ataques com espada para causar dano ao chefe.
- **Dash:** movimentação evasiva com período de invulnerabilidade.
- **Cristais permanentes:** estruturas que permanecem na arena e podem interagir com outros ataques.
- **Fragmentos de cristal:** itens coletáveis que aumentam o poder de ataque do jogador.
- **Interações entre ataques:** mecânicas que permitem que os ataques do chefe interajam com os cristais presentes na arena.
- **Interação com o ambiente:** oportunidades de utilizar elementos da arena para causar dano ao chefe.

## Finais

As escolhas e ações realizadas durante a batalha determinam os possíveis desfechos.

- **Final da Ganância:** o jogador acumula fragmentos suficientes, derrota o chefe e absorve seu cristal, tornando-se a criatura que enfrentou e reiniciando o ciclo.
- **Final Pacifista:** o jogador evita causar dano ao chefe e precisa sobreviver até que o desfecho seja liberado.
- **Final Soterrado:** o jogador utiliza as oportunidades criadas pelo ataque especial do chefe para derrubar as estruturas da arena sobre ele.

## Desenvolvimento

O Echo of Crystal foi desenvolvido individualmente durante um período de 9 dias para a NoneJam 13.

Toda a produção foi realizada por uma única pessoa, incluindo:

- Concepção e planejamento do jogo.
- Elaboração do Game Design Document (GDD).
- Programação e implementação das mecânicas.
- Criação dos sprites e elementos visuais em pixel art.
- Desenvolvimento dos sistemas e comportamentos dos personagens.

## Arquitetura e implementação

Durante o desenvolvimento, foi utilizada uma organização baseada em componentes, buscando separar responsabilidades e reduzir o acoplamento entre os sistemas.

Alguns dos conceitos e recursos técnicos aplicados foram:

- **Componentização:** divisão de funcionalidades em componentes independentes, facilitando a organização e manutenção dos comportamentos.
- **Event Bus:** sistema de comunicação baseado em eventos, permitindo que diferentes componentes interajam sem depender diretamente uns dos outros.
- **Máquina de estados:** organização dos comportamentos e transições do chefe durante o combate.
- **Separação de responsabilidades:** divisão da lógica de movimentação, combate, vida, ataques e demais funcionalidades em estruturas específicas.

## Tecnologias e ferramentas

- **GameMaker:** desenvolvimento do jogo.
- **GML (GameMaker Language):** programação das mecânicas e sistemas.
- **Pixel Art:** criação dos recursos visuais.

## Documentação

O projeto também contou com a elaboração de um **Game Design Document (GDD)**, utilizado para estruturar a proposta, definir as mecânicas, planejar os comportamentos do chefe e estabelecer as condições dos diferentes finais.

## Sobre o projeto

Este projeto foi desenvolvido como parte de uma Game Jam, com prazo limitado de 9 dias. Seu objetivo foi transformar uma proposta de Game Design em uma experiência jogável, explorando conceitos de programação, arquitetura de software e desenvolvimento de jogos.

O código e a implementação foram preservados conforme a versão desenvolvida durante o evento, mantendo o registro do trabalho realizado dentro das condições e do prazo da Game Jam.

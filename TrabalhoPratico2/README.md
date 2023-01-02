# Freedom_2

## Grupo 2

Membros:
* up202004179 - David Fang
* up202005658 - Mariana Azevedo

Contribuição:
* 50% - David Fang
* 50% - Mariana Azevedo
---
## Instalação e Execução

Para a execução é necessário ter o SWI-Prolog instalado com versão superior ou igual a 4.7.1.

Comandos:
```
?- consult('./play.pl').
?- play.
```

---

## Descrição do jogo

Freedom é um jogo de tabuleiro de 2 jogadores, onde cada jogador tem um conjunto de peças de cores pretas ou brancas. 

O objetivo do jogo é colocar peças no tabuleiro de forma a conseguir o maior número de peças da sua cor a formarem linhas de exatamente 4 peças.

O tabuleiro pode variar em termos de tamanho de modo a reduzir ou aumentar o tempo de jogo.

O jogo é jogado em turnos, onde cada jogador coloca uma peça no tabuleiro e depois o adversário joga. 

Em cada turno, o jogador apenas pode colocar uma peça num espaço vazio na vizinhança da última peça jogada pelo adversário. Caso não haja nenhum espaço disponível, o jogador pode jogar em qualquer lugar do tabuleiro que esteja vazio.

O jogo termina quando não houver mais espaços vazios no tabuleiro.

Ganha aquele jogador que tiver mais peças da sua cor a formarem linhas de exatamente 4 peças.

---

## Lógica do jogo

### Representação interna do estado do jogo

O estado do jogo (GameState) é constituído por um tabuleiro (Board), número de turno atual e a última jogada feita.  Um estado do jogo é inicializado através da função initial_state(+Size, -GameState), onde Size é o tamanho do tabuleiro, constituido por número de linhas e número de colunas, e GameState é o estado do jogo inicial.

O tabuleiro é representado por uma lista de listas de carateres, onde cada lista representa uma linha do tabuleiro e cada elemento da lista representa um espaço do tabuleiro, sendo que o carater 'b' representa uma peça preta (black), o carater 'w' representa uma peça branca(white) e o carater '-' representa um espaço vazio.

O número de turno atual é representado por um inteiro. É inicializado a 1 e é incrementado a cada turno.

A última jogada feita é representada por uma lista de 2 elementos, onde o primeiro elemento é a linha e o segundo elemento é a coluna da última jogada feita, o terceiro elemento é o carater da peça jogada.

Exemplos de estado:

Inicial:
![inicial](imgs/inicial.PNG)
Intermédio:
![intermedio](imgs/intermedio.PNG)
Final:
![final](imgs/final.PNG)

### Visualização do estado do jogo

A visualização do estado do jogo é feita através da função display_game(+GameState), que recebe um estado do jogo e imprime no ecrã o tabuleiro e turno do jogador atual, o jogador atual é determinado pelo número de turno atual (turno ímpar = jogador 1, turno par = jogador 2).

### Execução de jogadas

Uma jogada é executada através da função move(+GameState, +Move, -NewGameState), onde uma jogada Move é constituida pela linha, coluna e carater da peça a jogar, retornando o novo estado do jogo NewGameState, com o tabuleiro atualizado, número de turno incrementado a 1 e a última jogada com a jogada efetuada.

### Lista de Jogadas Válidas

A obtenção da lista de jogadas válidas é feita através da função valid_moves(+GameState, -ListOfMoves), onde GameState é o estado do jogo atual e ListOfMoves é uma lista de combinações de linha e coluna (índices) das jogadas válidas.

Existem dois casos de jogadas válidas:
- Quando o jogo é iniciado, ou seja, quando o número de turno é 1, esta função deve retornar todos os espaços vazios do tabuleiro.
- A partir do primeiro turno, esta função deve retornar, consoante a última jogada feita, os espaços vazios da vizinhança da jogada prévia. Caso não exista nenhuma, retorna todos os espaços vazios do tabuleiro. 

### Final do Jogo

O final do jogo é determinado através da função game_over(+GameState, -Winner), onde GameState é o estado do jogo atual e Winner é o tipo de final do jogo, podendo ser:
- 1 - empate - quando a pontuação dos jogadores for igual.
- 2 - vitória do jogador 1 - quando o jogador 1 tiver mais pontos.
- 3 - vitória do jogador 2 - quando o jogador 2 tiver mais pontos.

O jogo termina quando não existirem mais espaços vazios no tabuleiro, ou seja, quando no tabuleiro (Board) não existir nenhum carater '-'.

### Avaliação do Tabuleiro

Relativamente à avaliação do tabuleiro, esta é feita através da função value(+GameState, +Player, -Value), onde GameState é o estado do jogo atual, Player é o carater da peça do jogador atual e Value é a pontuação do tabuleiro para o jogador atual.

Embora não seja a solução ótima, deixaremos aqui uma explicação da lógica implementada por nós.

Esta função recorre à função auxiliar check_points(+Board, +NoRows, +NoCols, +Char, -Value) que, por sua vez, recorre a funções que fazem a contagem de pontos de linha a linha, coluna a coluna e diagonal a diagonal.

A verificação de uma sequência de 4 peças é feita através da função check_row(+Row, +Char, -Value), onde Row é uma lista de carateres, Char é o carater da peça do jogador atual e Value é a pontuação da linha para o jogador atual.

Esta função começa por separar a lista de carateres numa lista de sequências de carateres iguais através da função split_sequence(+Lista, -ListaDividida) e de seguida conta o número de sequências de 4 carateres iguais ao carater do jogador atual através da função count(+Lista, +Elemento, -N) no interior da ListaDividida e, por fim, incrementa o valor de Value pelo número de ocorrências contadas multiplicado por 4.

### Jogada do Computador

As jogadas do computador serão feitas através da função choose_move(+GameState, +Char, +PlayerType, -Move) onde GameState é o estado do jogo atual, Char é o carater da peça do jogador atual, PlayerType é o tipo de jogador (0 - humano, 1 - computador de nível fácil e 2 - computador de nível difícil) e Move é a jogada que irá ser realizada.

A função choose_move terá 3 casos, uma vez que temos 3 tipos de jogadores:
- 0 - Humano - a função apresentará as jogadas possíveis (valid_moves) e pedirá ao utilizador que escolha uma jogada, introduzindo o número da jogada pretendida.

- 1 - Computador de nível fácil - a função escolhe uma jogada aleatória através da função make_random_move(+ListOfMoves, +Char, -Move).

- 2 - Computador de nível difícil (greedy) - a função escolhe a jogada da lista de jogadas válidas que lhe dá a maior pontuação através da função make_greedy_move(+GameState, +ListOfMoves, +Char, -Move) que adota o algoritmo minimax.

Nota: algoritmo minimax não foi implementada devido à dificuldade encontrada. Mas deixaremos aqui uma possível lógica que poderia ser implementada.

Atendendo ao estado do jogo atual, seria previsto o estado do jogo após cada jogada possível, maximizando a pontuação do jogador atual através de uma função max_value(+GameState, Alpha, Beta, TempMove, BestMove) e minimizando a pontuação do jogador adversário através da função min_value(+GameState, Alpha, Beta, TempMove, BestMove). 
A jogada escolhida seria a que lhe desse a maior pontuação final.

---

## Conclusão

O trabalho foi bastante desafiante, pois foi a primeira vez que nos deparamos com a linguagem de programação Prolog. Aprendemos a utilizar a linguagem e a sua sintaxe, bem como a sua lógica de programação.

Embora havendo algumas dificuldades, conseguimos implementar a maior parte das funcionalidades pedidas. As dificuldades encontradas foram acerca da impletamentação de funções value e do algoritmo minimax na escolha da jogada do computador.

Contudo, acreditamos que nos esforçamos bastante e que, com mais tempo, conseguiríamos encontrar soluções para as dificuldades encontradas.

---

## Bibliografia

Manual de Prolog - https://www.swi-prolog.org/

Página do jogo - https://www.iggamecenter.com/en/rules/freedom

Algoritmo minimax - https://www.youtube.com/watch?v=zp3VMe0Jpf8&t=229s&ab_channel=JohnLevine

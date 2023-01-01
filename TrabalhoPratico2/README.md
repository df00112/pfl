# Freedom_2

## Grupo 2

Membros:
* up202004179 - David Fang
* up202005658 - Mariana Azevedo
---
Contribuição:
* 50% - David Fang
* 50% - Mariana Azevedo
---

## Instalação e Execução

Para a execução é necessário ter o SWI-Prolog instalado com versão superior ou igual a 4.7.1.

?- consult('./play.pl').

---

## Descrição do jogo

Freedom é um jogo de tabuleiro de 2 jogadores, onde cada jogador tem um conjunto de peças de cores pretas ou brancas. 

O objetivo do jogo é colocar peças no tabuleiro de forma a conseguir o maior número de peças da sua cor a formarem linhas de exatamente 4 peças.

O tabuleiro pode variar em termos de tamanho de modo a reduzir ou aumentar o tempo de jogo.

O jogo é jogado em turnos, onde cada jogador coloca uma peça no tabuleiro e depois o adversário joga. 

Em cada turno, o jogador apenas pode colocar uma peça num espaço vazio na vizinhança da última peça jogada pelo adversário. Caso não haja nenhum espaço disponível, o jogador pode jogar em qualquer lugar do tabuleiro que estivesse vazio.

O jogo termina quando não houver mais espaços vazios no tabuleiro.

---


    /*
    * create_board\3
    * create_board(+Size, +LineSize, -Board)
    * Brief: Cria um tabuleiro com o comprimento e largura especificados
    * Input: Size - número de linhas do tabuleiro
    *        LineSize - número de colunas do tabuleiro
    *        Board - tabuleiro
    */
create_board(0, _, []):- !.
create_board(Size, LineSize, [Line|Board]):- 
    create_line(LineSize, Line),
    Size1 is Size - 1,
    create_board(Size1, LineSize, Board).

    /*
    * create_line\2
    * create_line(+Size, -Line)
    * Brief: Cria uma linha do tabuleiro
    * Input: Size - número de colunas da linha
    *        Line - linha do tabuleiro
    */
create_line(0, []):- !.
create_line(Size, ['-'|Line]):-
    Size1 is Size - 1,
    create_line(Size1, Line).

    /*
    * get_cell\4
    * get_cell(+Board, +Line, +Column, -Cell)
    * Brief: Obtém uma célula do tabuleiro
    * Input: Board - tabuleiro
    *        Line - linha da célula
    *        Column - coluna da célula
    *        Cell - carater da peça na célula
    */
get_cell(Board, Line, Column, Cell):-
    nth0(Line, Board, LineList),
    nth0(Column, LineList, Cell).

    /*
    * change_cell\5
    * change_cell(+Board, +Line, +Column, +NewCell, -NewBoard)
    * Brief: Altera uma célula do tabuleiro
    * Input: Board - tabuleiro
    *        Line - linha da célula
    *        Column - coluna da célula
    *        NewCell - novo carater da peça na célula
    *        NewBoard - novo tabuleiro
    */
change_cell(Board, X, Y, NewCell, NewBoard):-
    nth0(X, Board, Row),
    replace(NewCell, Y, Row, NewRow),
    replace(NewRow, X, Board, NewBoard).

    /*
    * allEmptyCells\2
    * allEmptyCells(+Board, -EmptyCells)
    * Brief: Obtém todas as células vazias do tabuleiro
    * Input: Board - tabuleiro
    *        EmptyCells - lista de células vazias
    */
allEmptyCells(Board, EmptyCells):-
    findall((X, Y), (get_cell(Board, X, Y, '-')), EmptyCells).

    /*
    * game_over\2
    * game_over(+GameState, -Winner)
    * Brief: Verifica se o jogo terminou
    * Input: GameState - estado do jogo
    *        Winner - jogador vencedor
    */
game_over((Board, _, _), Winner):-
    flatten(Board, BoardList),
    \+ member('-', BoardList),

    %get the value of each player
    value((Board, _, _), 'w', P1Value),
    value((Board, _, _), 'b', P2Value),

    % compare the scores and return the final state
    % 1 - P1 wins
    % 2 - P2 wins
    % 3 - draw
    compare_score(P1Value, P2Value, Winner).


    /*
    * compare_score\3
    * compare_score(+P1Value, +P2Value, -Winner)
    * Brief: Compara os valores dos jogadores e retorna o estado do jogo final
    * Input: P1Value - valor do jogador 1
    *        P2Value - valor do jogador 2
    *        Winner - estado do jogo final
    */
compare_score(P1Value, P2Value, 1):-
    P1Value > P2Value, !.

compare_score(P1Value, P2Value, 2):-
    P1Value < P2Value, !.

compare_score(P1Value, P2Value, 3):-
    P1Value =:= P2Value, !.

test_game_over:-
    value(([['w','w','w','w'],['-','-','-','-'],['-','-','-','-'],['-','-','-','-']],1,[1,1,'w']), 'w', P1Value),
    print(P1Value), nl,
    value(([['w','w','w','w'],['-','-','-','-'],['-','-','-','-'],['-','-','-','-']],1,[1,1,'w']), 'b', P2Value),
    print(P2Value), nl,
    game_over(([['w','w','w','w'],
                ['b','b','w','b'],
                ['b','w','b','b'],
                ['b','b','w','w']],1,[1,1,'w']), Winner),
    print(Winner), nl,
    view_winner(Winner).
    
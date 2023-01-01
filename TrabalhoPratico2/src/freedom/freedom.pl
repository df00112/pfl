    /*
    * initiate_game\4
    * initiate_game(+Rows, +Cols, +Player1Type, +Player2Type)
    * Brief: Inicia o jogo
    * Input: Rows - número de linhas do tabuleiro
    *        Cols - número de colunas do tabuleiro
    *        Player1Type - tipo de jogador 1
    *        Player2Type - tipo de jogador 2
    */
initiate_game(Rows, Cols, Player1Type, Player2Type):-
    append([Rows],[Cols], Size),
    initial_state(Size, GameState),
    write('preparing to enter the loop'), nl,
    loop(GameState, Player1Type, Player2Type).

    /*
    * initial_state\2
    * initial_state(+Size, -GameState)
    * Brief: Inicializa o estado do jogo
    * Input: Size - tamanho do tabuleiro
    *        GameState - estado do jogo
    */
initial_state(Size, (Board, 1, [0,0,'b'])):-
    nth0(0, Size, Rows),
    nth0(1, Size, Cols),
    create_board(Rows, Cols, Board).

    /*
    * display_game\1
    * display_game(+GameState)
    * Brief: Mostra o estado do jogo no ecrã
    * Input: GameState - estado do jogo
    */
display_game(GameState):-
    view_board(GameState).

    /*
    * loop\3
    * loop(+GameState, +CurrentPlayer, +NextPlayer)
    * Brief: Ciclo principal do jogo
    * Input: GameState - estado do jogo
    *        CurrentPlayer - jogador atual
    *        NextPlayer - próximo jogador
    */
loop(GameState, _, _):-
    game_over(GameState, Winner), !,
    view_winner(Winner).

loop(GameState, CurrentPlayer, NextPlayer):-
    clear, nl,
    get_player_char(GameState, Char),
    display_game(GameState),
    choose_move(GameState, Char, CurrentPlayer, Move),
    move(GameState, Move, NewGameState),
    loop(NewGameState, NextPlayer, CurrentPlayer), !.


    /*
    * choose_move\4
    * choose_move(+GameState, +Char, +PlayerType, -Move)
    * Brief: Escolhe a jogada a fazer
    * Input: GameState - estado do jogo
    *        Char - carater do jogador ('w' ou 'b')
    *        PlayerType - tipo de jogador
    *        Move - jogada a fazer
    */
choose_move((Board, TurnNumber, LastMove), Char, 0, Move):-
    valid_moves((Board, TurnNumber, LastMove), 0, ListOfMoves),
    print('Valid moves: '), print(ListOfMoves), nl,
    length(Board, Rows),
    view_valid_moves(ListOfMoves, Rows, 1),
    write('Choose a move: '),
    length(ListOfMoves, Length),
    read_until_between(1, Length, Number),
    Index is Number - 1,
    nth0(Index, ListOfMoves, (X,Y)),
    Move = [X, Y, Char].

% easy bot (random)
choose_move((Board, TurnNumber, LastMove), Char, 1, Move):-
    valid_moves((Board, TurnNumber, LastMove), 1, ListOfMoves),
    make_random_move(ListOfMoves, Char, Move).

% greedy bot
choose_move((Board, TurnNumber, LastMove), Char, 2, Move):-
    valid_moves((Board, TurnNumber, LastMove), 2, ListOfMoves),
    make_greedy_move((Board, TurnNumber, LastMove), ListOfMoves, Char, Move).

    /*
    * valid_moves\3
    * valid_moves(+GameState, +Player, -ListOfMoves)
    * Brief: Devolve a lista de jogadas válidas
    * Input: GameState - estado do jogo
    *        Player - jogador (não necessário)
    *        ListOfMoves - lista de jogadas válidas
    */
% valid_moves((Board, TurnNumber, LastMove), Player, ListOfMoves)
valid_moves((Board, 1, _), _, ListOfMoves):-
    allEmptyCells(Board, ListOfMoves).

valid_moves((Board, TurnNumber, [X,Y,_]), _, ListOfMoves):-
    TurnNumber > 1,
    get_neighbours(Board, X, Y, Neighbours),
    check_neighbours(Board, Neighbours, EmptyNeighbours),
    get_valid_moves(Board, EmptyNeighbours, ReversedListOfMoves),
    reverse(ReversedListOfMoves, ListOfMoves).

    /*
    * get_player_char\2
    * get_player_char(+GameState, -Char)
    * Brief: Devolve o carater do jogador atual
    * Input: GameState - estado do jogo
    *        Char - carater do jogador ('w' ou 'b')
    */
get_player_char((_, TurnNumber, _), Char):-
    Player is TurnNumber mod 2,
    (Player =:= 0 -> Char = 'b'; Char = 'w').


    /*
    * make_random_move\3
    * make_random_move(+ListOfMoves, +Char, -Move)
    * Brief: Escolhe uma jogada aleatória
    * Input: ListOfMoves - lista de jogadas válidas
    *        Char - carater do jogador ('w' ou 'b')
    *        Move - jogada a fazer
    */
make_random_move(ListOfMoves, Char, Move):-
    length(ListOfMoves, Length),
    random(0, Length, Index),
    nth0(Index, ListOfMoves, (X,Y)),
    Move = [X, Y, Char].

    /*
    * make_greedy_move\4
    * make_greedy_move(+GameState, +ListOfMoves, +Char, -Move)
    * Brief: Escolhe a jogada que mais pontos dá (não funcional)
    * Input: GameState - estado do jogo
    *        ListOfMoves - lista de jogadas válidas
    *        Char - carater do jogador ('w' ou 'b')
    *        Move - jogada a fazer
    */
make_greedy_move((Board, TurnNumber, LastMove), ListOfMoves, Char, Move):-
    length(ListOfMoves, Length),
    random(0, Length, Index),
    nth0(Index, ListOfMoves, (X,Y)),
    Move = [X, Y, Char].    

    /*
    * move\3
    * move(+GameState, +Move, -NewGameState)
    * Brief: Faz a jogada, alterando o estado do jogo
    * Input: GameState - estado do jogo
    *        Move - jogada a fazer
    *        NewGameState - novo estado do jogo
    */
move((Board, TurnNumber, _), [X,Y,Char], (NewBoard, NewTurnNumber, NewLastMove)):-
    change_cell(Board, X, Y, Char, NewBoard),
    NewTurnNumber is TurnNumber + 1,
    NewLastMove = [X,Y,Char].


    /*
    * value\3
    * value(+GameState, +Player, -Value)
    * Brief: Devolve o valor do estado do jogo para o jogador
    * Input: GameState - estado do jogo
    *        Player - carater do jogador
    *        Value - valor do estado do jogo
    */
value((Board, _, _), Player, Value):-
    length(Board, Rows),
    nth0(0, Board, FirstRow),
    length(FirstRow, Cols),
    check_points(Board, Rows, Cols, Player, Value).

    /*
    * check_points\5
    * check_points(+Board, +NoRows, +NoCols, +Char, -Value)
    * Brief: Devolve o valor do estado do jogo para o jogador
    * Input: Board - tabuleiro
    *        NoRows - número de linhas do tabuleiro
    *        NoCols - número de colunas do tabuleiro
    *        Char - carater do jogador
    *        Value - valor do estado do jogo do jogador identificado por Char
    */
check_points(Board, NoRows, NoCols, Char, Value):-
    check_rows(Board, NoRows, Char, RowValue),
    check_cols(Board, NoCols, Char, ColValue),
    % check_diagonals(),
    Value is RowValue + ColValue.


    /*
    * check_row\3
    * check_row(+Row, +Char, -Value)
    * Brief: Verifica a pontuação de jogo numa linha
    * Input: Row - linha do tabuleiro
    *        Char - carater do jogador
    *        Value - pontuação da linha
    */
check_row([], _, 0).
check_row(Row, Char, Value):-
    split_sequence(Row, ListOfSequences),
    count(ListOfSequences, [Char,Char,Char,Char], Occurrences),
    Value is Occurrences * 4.


    /*
    * check_rows\4
    * check_rows(+Board, +NoRows, +Char, -Value)
    * Brief: Verifica a pontuação de jogo em todas as linhas
    * Input: Board - tabuleiro
    *        NoRows - número de linhas do tabuleiro
    *        Char - carater do jogador
    *        Value - pontuação de quadras horizontais
    */
check_rows([], _, _, 0).
check_rows([Row|Rows], NoRows, Char, Value):-
    check_row(Row, Char, RowValue),
    check_rows(Rows, NoRows, Char, RowsValue),
    Value is RowValue + RowsValue.


    /* 
    * check_cols\4
    * check_cols(+Board, +NoCols, +Char, -Value)
    * Brief: Verifica a pontuação de jogo em todas as colunas
    * Input: Board - tabuleiro
    *        NoCols - número de colunas do tabuleiro
    *        Char - carater do jogador
    *        Value - pontuação de quadras verticais
    */
% the columns can be obtained by transposing the board
check_cols(Board, NoCols, Char, Value):-
    transpose(Board, TransposedBoard),
    check_rows(TransposedBoard, NoCols, Char, Value).

initiate_game(Rows, Cols, Player1Type, Player2Type):-
    append([Rows],[Cols], Size),
    initial_state(Size, GameState),
    loop(GameState, Player1Type, Player2Type).


initial_state(Size, (Board, 1, [0,0,'-'])):-
    nth0(0, Size, Rows),
    nth0(1, Size, Cols),
    create_board(Rows, Cols, Board).


display_game(GameState):-
    view_board(GameState).


loop(GameState, CurrentPlayer, NextPlayer):-
    game_over(GameState, Winner), !,
    view_winner(Winner).

loop(GameState, CurrentPlayer, NextPlayer):-
    display_game(GameState),
    choose_move(GameState, CurrentPlayer, Move),
    move(GameState, Move, NewGameState),
    display_game(NewGameState),
    loop(NewGameState, NextPlayer, CurrentPlayer).


%invalid move
loop(GameState, CurrentPlayer, NextPlayer):-
    view_invalid_move,
    sleep(5),
    loop(GameState, CurrentPlayer, NextPlayer).


% choose_move((Board, TurnNumber, LastMove), PlayerType, Move)
choose_move((Board, TurnNumber, LastMove), 0, Move):-
    Player is TurnNumber mod 2,
    (Player =:= 0 -> Char = 'w'; Char = 'b'),
    valid_moves((Board, TurnNumber, LastMove), Player, ListOfMoves),
    view_valid_moves(ListOfMoves),
    get_move(ListOfMoves, Move),
    move((Board, TurnNumber, LastMove), Move, NewGameState),
    display_game(NewGameState),
    loop(NewGameState, NextPlayer, CurrentPlayer).


% valid_moves((Board, TurnNumber, LastMove), Player, ListOfMoves)
% if turnumber is 1, then it is the first move, so we can choose any cell
valid_moves((Board, 1, _), _, ListOfMoves):-
    allEmptyCells(Board, ListOfMoves).

valid_moves((Board, TurnNumber, [X,Y,_]), _, ListOfMoves):-
    get_neighbours(Board, X, Y, Neighbours),
    check_neighbours(Board, Neighbours, EmptyNeighbours),
    get_valid_moves(Board, EmptyNeighbours, ListOfMoves).


valid_moves((Board, TurnNumber, [X,Y,Char]), Player, ListOfMoves):-
    print('last move: '), print([X,Y,Char]), nl.


move((Board, TurnNumber, _), [X,Y,Char], (NewBoard, NewTurnNumber, NewLastMove)):-
    change_cell(Board, X, Y, Char, NewBoard),
    NewTurnNumber is TurnNumber + 1,
    NewLastMove = Move.

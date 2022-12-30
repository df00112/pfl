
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


loop(GameState, _, _):-
    game_over(GameState, Winner), !,
    view_winner(Winner).

loop(GameState, CurrentPlayer, NextPlayer):-
    get_player_char(GameState, Char),
    display_game(GameState),
    choose_move(GameState, Char, CurrentPlayer, Move),
    move(GameState, Move, NewGameState),
    display_game(NewGameState),
    loop(NewGameState, NextPlayer, CurrentPlayer), !.


% choose_move((Board, TurnNumber, LastMove), Player, PlayerType, Move)

% human
choose_move((Board, TurnNumber, LastMove), Char, 0, Move):-
    valid_moves((Board, TurnNumber, LastMove), Player, ListOfMoves),
    get_move(ListOfMoves, Char, Move),
    move((Board, TurnNumber, LastMove), Move, NewGameState),
    display_game(NewGameState).

% easy bot (random)
choose_move((Board, TurnNumber, LastMove), Char, 1, Move):-
    print('Bot move should be random').


% greedy bot
choose_move((Board, TurnNumber, LastMove), Char, 2, Move):-
    print('Bot move should be greedy').


% valid_moves((Board, TurnNumber, LastMove), Player, ListOfMoves)
valid_moves((Board, 1, _), _, ListOfMoves):-
    allEmptyCells(Board, ListOfMoves).

valid_moves((Board, TurnNumber, [X,Y,_]), _, ListOfMoves):-
    TurnNumber > 1,
    get_neighbours(Board, X, Y, Neighbours),
    check_neighbours(Board, Neighbours, EmptyNeighbours),
    get_valid_moves(Board, EmptyNeighbours, ReversedListOfMoves),
    reverse(ReversedListOfMoves, ListOfMoves).


get_move(ListOfMoves, Char, Move):-
    print('Valid moves: '), print(ListOfMoves), nl,
    length(ListOfMoves, Length),
    reverse(ListOfMoves, ReversedListOfMoves),
    view_valid_moves(ReversedListOfMoves),
    write('Choose a move: '),
    read_until_between(1, Length, Number),
    Index is Number - 1,
    nth0(Index, ListOfMoves, (X,Y)),
    Move = [X, Y, Char].
    

get_player_char((_, TurnNumber, _), Char):-
    Player is TurnNumber mod 2,
    (Player =:= 0 -> Char = 'w'; Char = 'b').



move((Board, TurnNumber, _), [X,Y,Char], (NewBoard, NewTurnNumber, NewLastMove)):-
    change_cell(Board, X, Y, Char, NewBoard),
    NewTurnNumber is TurnNumber + 1,
    NewLastMove = [X,Y,Char].

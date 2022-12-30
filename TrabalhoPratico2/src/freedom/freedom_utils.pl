:- use_module(library(lists)).

view_invalid_move:-
    menu_empty_line,
    menu_filled_line,
    menu_empty_line,
    menu_text('Invalid move! Try again!'),
    menu_empty_line,
    menu_filled_line,
    menu_empty_line.

check_neighbours(Board, Neighbours, EmptyNeighbour):-
    check_neighbours(Board, Neighbours, [], EmptyNeighbour).

check_neighbours(_, [], EmptyNeighbour, EmptyNeighbour).
check_neighbours(Board, [(X,Y)|Xs], Temp, EmptyNeighbour):-
    get_cell(Board, X, Y, Cell),
    (Cell = '-' -> NewTemp = [(X,Y)|Temp]; NewTemp = Temp),
    check_neighbours(Board, Xs, NewTemp, EmptyNeighbour).

% if EmptyNeighbour is empty, it means that there are no empty neighbours
% then every empty cell is a valid move
get_valid_moves(Board, EmptyNeighbour, ValidMoves):-
    (EmptyNeighbour = [] -> allEmptyCells(Board, ValidMoves); ValidMoves = EmptyNeighbour).

translate_coords([], []).
% example of translation: (0,0) -> "A10", (1,0) -> "A9", (0,1) -> "B10", (5,5) -> "F5"
translate_coords([(X,Y)|Xs], [(Letter,Number)|Ys]):-
    translate_coords(Xs, Ys),
    Number is 10 - Y,
    LetterCode is X + 65,
    char_code(Letter, LetterCode).


% view_valid_moves(ListOfMoves)
% show options in a list of moves with the format: "1. A10", "2. A9", "3. B10", "4. F5"...
view_valid_moves([]).
view_valid_moves([(Letter,Number)|Xs]):-
    view_valid_moves(Xs),
    length(Xs, Length),
    Index is Length + 1,
    format('~d. ~p~d~t~75|~n', [Index, Letter, Number]).


view_winner(Player):-
    clear,
    menu_filled_line,
    menu_empty_line,
    show_winner(Player),
    menu_empty_line,
    menu_filled_line.


test_translation:-
    translate_coords([(0,0),(1,0),(0,1),(5,5)],List),
    print(List).


test_show_options:-
    translate_coords([(0,0),(1,0),(0,1),(5,5)],List),
    print(List),nl,
    view_valid_moves(List).


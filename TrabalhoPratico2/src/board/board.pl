:- use_module(library(lists)).

% create a board with the given size
create_board(0, _, []):- !.
create_board(Size, LineSize, [Line|Board]):- 
    create_line(LineSize, Line),
    Size1 is Size - 1,
    create_board(Size1, LineSize, Board).

% create a line with the given size
create_line(0, []):- !.
create_line(Size, ['-'|Line]):-
    Size1 is Size - 1,
    create_line(Size1, Line).

get_cell(Board, Line, Column, Cell):-
    nth0(Line, Board, LineList),
    nth0(Column, LineList, Cell).

change_cell(Board, X, Y, NewCell, NewBoard):-
    nth0(X, Board, Row),
    replace(NewCell, Y, Row, NewRow),
    replace(NewRow, X, Board, NewBoard).


allEmptyCells(Board, EmptyCells):-
    findall((X, Y), (get_cell(Board, X, Y, '-')), EmptyCells).


% game is over when all of '-' are replaced by 'w' or 'b'
game_over((Board, _, _), Winner):-
    flatten(Board, BoardList),
    \+ member('-', BoardList),
    Winner is 1.
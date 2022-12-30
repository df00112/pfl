:- consult('../menu/menu_utils.pl').

view_board((Board, TurnNumber, _)):-
    %if TurnNumber is odd, it's player 1's Turn, else is player 2s turn
    (TurnNumber mod 2 =:= 0 -> turn_p2_header; turn_p1_header),
    menu_empty_line,
    %get the length of the board
    length(Board, N),
    %get the length of the first line
    nth0(0, Board, Line),
    length(Line, M),
    board_letter_line(M),
    view_lines(Board, N),
    menu_empty_line,
    menu_filled_line.

view_lines(_, 0).
view_lines([X|Xs], N):-
    view_line(X, N),
    Ns is N - 1,
    view_lines(Xs, Ns).

view_line(X, N):-
    board_cell_line(N, X), nl.
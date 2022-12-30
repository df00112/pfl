

view_board(board(X)):- 
        board_letter_line(['A','B','C','D','E','F','G','H','I','J']),
		view_lines(X,10),
        board_filled_line.

view_lines(_,0).
view_lines([X|Xs],N):- view_line(X,N),
	     Ns is N-1,
	     view_lines(Xs,Ns).

view_line(X,N):-
    board_cell_line(N,X).

    board_cell_line(Number, Cells):-
    concat([Number],Cells,X2),
    board_filled_line,
    format('*~t~d ~18|| ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p |~t*~75|~n', X2).v
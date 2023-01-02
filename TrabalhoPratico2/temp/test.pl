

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
    format('*~t~d ~18|| ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p | ~p |~t*~75|~n', X2).


    
check_row([X,X,X,X,Y|Rest], Char, Value):-
    X \= Y,
    X = Char,
    NewValue is Value + 4,
    write('Value is '), print(Value), nl,
    write('NewValue is '), print(NewValue), nl,
    check_row(Rest, Char, NewValue).

test_check_row:-
    write('Testing check_row/3'), nl,
    write('Value should be 4'), nl,
    check_row(['w','w','w','w','b','b','b','b','b','b','b','b','b','b','b','b'], 'w', 0),
    write('End'), nl.


check_rows(_, 0, _, InitialValue, Value):-
    Value is InitialValue.

check_rows(Board, NoRows, Char, InitialValue, Value):-
    NoRows >= 1,
    Index is NoRows - 1,
    nth0(Index, Board, Row),
    check_row(Row, Char, Points),
    NewNoRows is NoRows - 1,
    Value is InitialValue + Points,
    check_rows(Board, NewNoRows, Char, Value, Value).


check_rows(Board, NoRows, Char, InitialValue, Value):-
    print('Current Value: '), print(InitialValue), nl,
    NoRows >= 1,
    print('NoRows: '), print(NoRows), nl,
    Index is NoRows - 1,
    print('Index: '), print(Index), nl,
    nth0(Index, Board, Row),
    check_row(Row, Char, Points),
    NewNoRows is NoRows - 1,
    Value is InitialValue + Points,
    print('Total: '), print(Value), nl,nl,
    check_rows(Board, NewNoRows, Char, Value, Value).

% find all diagonals of the board from the top left to the bottom right
% example [[1,2,3],[4,5,6],[a,b,c]] -> [[1,5,c],[2,6],[3],[4,b],[a]]
diagonals([], []).
diagonals([Row|Rows], Diagonals):-
    diagonals(Rows, Diagonals1),
    diagonals(Row, 0, Diagonals2),
    append(Diagonals1, Diagonals2, Diagonals).

diagonals([], _, []).
diagonals([_|Row], Index, [Diagonal|Diagonals]):-
    diagonal(Row, Index, Diagonal),
    NewIndex is Index + 1,
    diagonals(Row, NewIndex, Diagonals).

diagonal([], _, []).
diagonal([Cell|Row], Index, [Cell|Diagonal]):-
    NewIndex is Index + 1,
    diagonal(Row, NewIndex, Diagonal).

test_diagonals:-
    diagonals([[1,2,3],[4,5,6],[a,b,c]], Diagonals),
    print(Diagonals).

test_value:-
    value(([[w,w,w,w],[w,w,w,w],[w,-,-,-],[w,-,-,-]], _, _), 'w', Value),
    print(Value), nl.


test:-
    create_board(10, 10, B),
    view_board((B,2,[])), %ask for input
    get_cell(B, 0, 0, Cell),
    write(Cell), nl,
    change_cell(B, 0, 0, 'w', NewB),
    view_board((NewB,2,[])),
    change_cell(NewB, 0, 1, 'b', NewGameState),
    get_cell(NewGameState, 0, 1, Cell2),
    write(Cell2), nl,
    view_board((NewGameState,2,[])).
    %then next turn

test_valid_moves:-
    create_board(10, 10, B),
    change_cell(B, 0, 0, 'w', New),
    change_cell(New, 0, 1, 'w', NewB),
    change_cell(NewB, 1, 0, 'w', NewB2),
    change_cell(NewB2, 1, 1, 'w', NewB3),
    view_board((NewB3,1,[0,0,'w'])),
    valid_moves((NewB3,2,[0,0,'w']), 'b', ValidMoves),
    print(ValidMoves).

read_until_inside_list(List, Value) :-
    format("Please enter a number inside the list: ~w\n", [List]),
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    member(Value, List), !.
read_until_inside_list(List, Value) :- read_until_inside_list(List, Value).



test_translation:-
    translate_coords([(0,0),(1,0),(0,1),(5,5)],List),
    print(List).


test_show_options:-
    translate_coords([(0,0),(1,0),(0,1),(5,5)],List),
    print(List),nl,
    view_valid_moves(List).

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
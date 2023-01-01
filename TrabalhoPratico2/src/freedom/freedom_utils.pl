    /*
    * check_neighbours\3
    * check_neighbours(+Board, +Neighbours, -EmptyNeighbours)
    * Brief: Devolve a lista de vizinhos vazios
    * Input: Board - tabuleiro
    *        Neighbours - lista de vizinhos
    *        EmptyNeighbours - lista de vizinhos vazios
    */
check_neighbours(Board, Neighbours, EmptyNeighbour):-
    check_neighbours(Board, Neighbours, [], EmptyNeighbour).

check_neighbours(_, [], EmptyNeighbour, EmptyNeighbour).
check_neighbours(Board, [(X,Y)|Xs], Temp, EmptyNeighbour):-
    get_cell(Board, X, Y, Cell),
    (Cell = '-' -> NewTemp = [(X,Y)|Temp]; NewTemp = Temp),
    check_neighbours(Board, Xs, NewTemp, EmptyNeighbour).

    /*
    * get_valid_moves\3
    * get_valid_moves(+Board, +EmptyNeighbours, -ValidMoves)
    * Brief: Devolve a lista de jogadas válidas
    * Input: Board - tabuleiro
    *        EmptyNeighbours - lista de vizinhos vazios
    *        ValidMoves - lista de jogadas válidas
    */
get_valid_moves(Board, EmptyNeighbour, ValidMoves):-
    (EmptyNeighbour = [] -> allEmptyCells(Board, ValidMoves); ValidMoves = EmptyNeighbour).

    /*
    * view_valid_moves\3
    * view_valid_moves(+ListOfMoves, +NoRows, +Index)
    * Brief: Mostra as jogadas válidas
    * Input: ListOfMoves - lista de jogadas válidas
    *        NoRows - número de linhas do tabuleiro
    *        Index - índice da jogada
    */
view_valid_moves([], _, _).
view_valid_moves([(Number,Letter)|Xs], NoRows, Index):-
    num_to_letter(Letter, ShownLetter),
    ShownNumber is NoRows - Number,
    format('~d. ~p~d~t~75|~n', [Index, ShownLetter, ShownNumber]),
    NewIndex is Index + 1,
    view_valid_moves(Xs, NoRows, NewIndex).

    /*
    * view_winner\1
    * view_winner(+Player)
    * Brief: Mostra o vencedor
    * Input: Player - carater do jogador vencedor
    */
view_winner(0):-
    % its a draw, no winner
    clear, nl,
    menu_filled_line,
    menu_empty_line,
    menu_text_line('It\'s a draw! No winner!'),
    menu_empty_line,
    menu_filled_line.
view_winner(Player):-
    clear, nl,
    menu_filled_line,
    menu_empty_line,
    show_winner(Player),
    menu_empty_line,
    menu_filled_line.

    /*
    * num_to_letter\2
    * num_to_letter(+Number, -Letter)
    * Brief: Converte o número para a letra correspondente
    */
num_to_letter(0, 'A').
num_to_letter(1, 'B').
num_to_letter(2, 'C').
num_to_letter(3, 'D').
num_to_letter(4, 'E').
num_to_letter(5, 'F').
num_to_letter(6, 'G').
num_to_letter(7, 'H').
num_to_letter(8, 'I').
num_to_letter(9, 'J').
num_to_letter(10, 'K').
num_to_letter(11, 'L').
num_to_letter(12, 'M').

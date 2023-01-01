//print a initial game menu with the options to play, see the rules or exit the game
menu:-
    write('Welcome to Freedom!'), nl,
    write('1. Play'), nl,
    write('2. About the game'), nl,
    write('3. Exit'), nl,
    write('Choose an option: '), nl,
    read(Option),
    (Option =:= 1 -> play;
    Option =:= 2 -> info;
    Option =:= 3 -> halt;
    write('Invalid option!'), nl, menu).

//print the informations of the game
info:-
    write('Freedom is a is a two-player board game played on a square 10×10 board.'), nl, nl,
    write('The goal of the game:'), nl,
    write('To have more pieces, than your opponent, that live in a rows of 4 (in all possible directions), at the end of the game.'), nl, nl,
    write('Play rules:'), nl,
    write('1. Players alternately place pieces in the fields.'), nl,
    write('2. Game begins by placing a white figure in any field on table.'), nl,
    write('3. The next player in next turn is obliged to play his move to one of the empty fields fields that are adjacent field that was played the previous move.'), nl,
    write('4. The situation where a player can not play a move by the previous rule, he has the right "freedom" to play anywhere on the empty field on table.'), nl,
    write('5. The game ends when all fields are filled.').

//print 10X10 board
printBoard:-
    write('         Board       '), nl,
    write('10. . . . . . . . . .'), nl,
    write('9 . . . . . . . . . .'), nl,
    write('8 . . . . . . . . . .'), nl,
    write('7 . . . . . . . . . .'), nl,
    write('6 . . . . . . . . . .'), nl,
    write('5 . . . . . . . . . .'), nl,
    write('4 . . . . . . . . . .'), nl,
    write('3 . . . . . . . . . .'), nl,
    write('2 . . . . . . . . . .'), nl,
    write('1 . . . . . . . . . .'), nl,
    write('  A B C D E F G H I J'), nl.


view_valid_moves([(Number,Letter)|Xs], Length):-
    view_valid_moves(Xs),
    length(Xs, Length),
    Index is Length + 1,
    num_to_letter(Letter, ShownLetter),
    format('~d. ~p~d~t~75|~n', [Index, ShownLetter, Number]).


view_invalid_move:-
    menu_empty_line,
    menu_filled_line,
    menu_empty_line,
    menu_text('Invalid move! Try again!'),
    menu_empty_line,
    menu_filled_line,
    menu_empty_line.
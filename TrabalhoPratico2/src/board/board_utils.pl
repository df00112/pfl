    /*
    * letters_n\2
    * letters_n(+N, -Letters)
    * Brief: Cria uma lista com as letras do alfabeto, vai desde A até a N-ésima letra
    * Input: N - número de letras a criar
    *        Letters - lista com as letras
    */
letters_n(0, []):- !.
letters_n(N, [Letter|Letters]):-
    Letter is 65 + N - 1,
    N1 is N - 1,
    letters_n(N1, Letters).


    /*
    * invert\2
    * invert(+List, -InvertedList)
    * Brief: Inverte uma lista
    * Input: List - lista a inverter
    *        InvertedList - lista invertida
    */
invert([],[]).
invert([X|Xs],Ys):- 
    invert(Xs,Zs), 
    append(Zs,[X],Ys).


    /*
    * board_letter_line\1
    * board_letter_line(+Count)
    * Brief: Mostra a linha com as letras do tabuleiro
    * Input: Count - número de letras a mostrar
    */
board_letter_line(Count):-
    letters_n(Count, Letters),
    invert(Letters, InvertedLetters),
    write('*    '),
    print_letters(InvertedLetters), 
    format('~t*~75|~n',[]).


    /*
    * print_letters\1
    * print_letters(+Letters)
    * Brief: Mostra as letras do tabuleiro
    * Input: Letters - lista com as letras
    */
print_letters([]):- !.
print_letters([Letter|Letters]):-
    char_code(Char, Letter),
    format(' ~t~p~2|', [Char]),
    print_letters(Letters).


    /*
    * board_cell_line\2
    * board_cell_line(+Number, +Cells)
    * Brief: Mostra uma linha do tabuleiro
    * Input: Number - número da linha
    *        Cells - lista com as peças da linha
    */
board_cell_line(Number, Cells):-
    format('*~t~d ~5|', [Number]),
    print_line(Cells),
    format(' ~t*~75|',[]).


    /*
    * print_line\1
    * print_line(+Cells)
    * Brief: Mostra as peças de uma linha
    * Input: Cells - lista com as peças da linha
    */
print_line([]):- !.
print_line([Cell|Cells]):-
    format(' ~t~p~2|', [Cell]),
    print_line(Cells).
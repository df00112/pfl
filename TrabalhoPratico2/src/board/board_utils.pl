
letters_n(0, []):- !.
letters_n(N, [Letter|Letters]):-
    Letter is 65 + N - 1,
    N1 is N - 1,
    letters_n(N1, Letters).

% invert a List
invert([],[]).
invert([X|Xs],Ys):- 
    invert(Xs,Zs), 
    append(Zs,[X],Ys).

board_letter_line(Count):-
    letters_n(Count, Letters),
    invert(Letters, InvertedLetters),
    write('*    '),
    print_letters(InvertedLetters), 
    format('~t*~75|~n',[]).

print_letters([]):- !.
print_letters([Letter|Letters]):-
    char_code(Char, Letter),
    format(' ~t~p~2|', [Char]),
    print_letters(Letters).


board_cell_line(Number, Cells):-
    format('*~t~d ~5|', [Number]),
    print_line(Cells),
    format(' ~t*~75|',[]).

print_line([]):- !.
print_line([Cell|Cells]):-
    format(' ~t~p~2|', [Cell]),
    print_line(Cells).
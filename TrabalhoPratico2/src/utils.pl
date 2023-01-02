
    /*
    * clear\0   
    * Brief: Função que limpa o ecrã
    */
clear :- write('\e[2J').

%----------------------------------------------Input

    /*
    * read_number\1
    * read_number(-X)
    * Brief: Função que lê um número do input
    * Input: X - Número lido
    */
read_number(X) :- read_number(X, 0).
read_number(X,X) :- peek_code(10), get_code(10), !.
read_number(X,Acc) :- 
    get_code(C), 
    C >= 48, 
    C =< 57, 
    NewAcc is Acc*10 + C - 48, 
    read_number(X,NewAcc).

    /*
    * read_until_between\3
    * read_until_between(+Min, +Max, -Value)
    * Brief: Função que lê um número do input e verifica se este está entre um intervalo
    * Input: Min - Limite inferior do intervalo
    *        Max - Limite superior do intervalo
    *        Value - Número lido
    */
read_until_between(Min, Max, Value) :-
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    Value >= Min,
    Value =< Max, !.
read_until_between(Min,Max,Value) :- read_until_between(Min,Max,Value).

    /*
    * read_until_match\2
    * read_until_match(+Target, -Value)
    * Brief: Função que lê um número do input e verifica se este é igual a um valor
    * Input: Target - Valor a comparar
    *        Value - Número lido
    */
read_until_match(Target, Value) :-
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    Value = Target, !.
read_until_match(Target, Value) :- read_until_match(Target, Value).

%----------------------------------------------List

    /*
    * concat\3
    * concat(+List1, +List2, -List3)
    * Brief: Função que concatena duas listas
    * Input: List1 - Primeira lista
    *        List2 - Segunda lista
    *        List3 - Lista resultante da concatenação
    */
concat(List1, List2, List3) :-
    append(List1, List2, List3).

    /*
    * replace\4
    * replace(+Value, +Index, +List, -NewList)
    * Brief: Função que substitui um elemento de uma lista
    * Input: Value - Valor a substituir
    *        Index - Índice do elemento a substituir
    *        List - Lista original
    *        NewList - Lista resultante da substituição
    */
replace(Value, Index, List, NewList) :-
    length(List, Length),
    Index < Length,
    replace(Value, Index, List, NewList, []).

replace(Value, 0, [_|T], L2, Aux) :-
    append(Aux, [Value], Aux1),
    append(Aux1, T, L2), !.

replace(Value, Index, [H|T], L2, Aux) :-
    Index > 0,
    append(Aux, [H], Aux1),
    Index1 is Index - 1,
    replace(Value, Index1, T, L2, Aux1).

    /*
    *flatten\2
    * flatten(+List, -FlatList)
    * Brief: Função que coloca todos os elementos encontrados numa lista numa só lista
    * Input: List - Lista a aplanar
    *        FlatList - Lista resultante
    */
flatten(List, FlatList) :-
    flatten(List, [], FlatList0),
    !,
    FlatList = FlatList0.
  
flatten(Var, Tl, [Var|Tl]) :-
    var(Var),
    !.
flatten([], Tl, Tl) :- !.
  flatten([Hd|Tl], Tail, List) :-
    !,
    flatten(Hd, FlatHeadTail, List),
    flatten(Tl, Tail, FlatHeadTail).
flatten(NonList, Tl, [NonList|Tl]).

% assuming that the board is a list of lists of size N x M, N>1, M>1


    /*
    * get_neighbours\4
    * get_neighbours(+Board, +Row, +Column, -Neighbours)
    * Brief: Função que retorna os vizinhos (as coordenadas - (X,Y)) de um elemento
    * Input: Board - Tabuleiro
    *        Row - Linha do elemento
    *        Column - Coluna do elemento
    *        Neighbours - Lista de vizinhos
    */
get_neighbours(Board, Row, Column, Neighbours) :-
    length(Board, N),
    nth0(0, Board, Line),
    length(Line, M),
    Row >= 0,
    Row =< (N - 1),
    Column >= 0,
    Column =< (M - 1),
    get_neighbours(N, M, Row, Column, Neighbours).

get_neighbours(NoRows, NoCols, 0, 0, Neighbours) :-
    NoRows >= 2,
    NoCols >= 2,
    Neighbours = [          (0, 1), 
                    (1, 0), (1, 1)], !.

get_neighbours(NoRows, NoCols, 0, Column, Neighbours) :-
    NoRows >= 2,
    NoCols >= 3,
    Column > 0,
    Column < NoCols - 1,
    Column1 is Column - 1,
    Column2 is Column + 1,
    Neighbours = [  (0, Column1),                 (0, Column2), 
                    (1, Column1),   (1, Column),  (1, Column2)], !.

get_neighbours(NoRows, NoCols, 0, Column, Neighbours) :-
    NoRows >= 2,
    NoCols >= 2,
    Column =:= NoCols - 1,
    Column1 is Column - 1,
    Neighbours = [  (0, Column1), 
                    (1, Column1), (1, Column)], !.

get_neighbours(NoRows, NoCols, Row, 0, Neighbours) :-
    NoRows >= 3,
    NoCols >= 2,
    Row > 0,
    Row < NoRows - 1,
    Row1 is Row - 1,
    Row2 is Row + 1,
    Neighbours = [  (Row1, 0),  (Row1, 1), 
                                (Row, 1), 
                    (Row2, 0),  (Row2, 1)], !.

get_neighbours(NoRows, NoCols, Row, Column, Neighbours) :-
    NoRows >= 3,
    NoCols >= 3,
    Row > 0,
    Row < NoRows - 1,
    Column > 0,
    Column < NoCols - 1,
    Row1 is Row - 1,
    Row2 is Row + 1,
    Column1 is Column - 1,
    Column2 is Column + 1,
    Neighbours = [  (Row1, Column1), (Row1, Column), (Row1, Column2), 
                    (Row, Column1),                  (Row, Column2), 
                    (Row2, Column1), (Row2, Column), (Row2, Column2)], !.

get_neighbours(NoRows, NoCols, Row, Column, Neighbours) :-
    NoRows >= 3,
    NoCols >= 2,
    Row > 0,
    Row < NoRows - 1,
    Column =:= NoCols - 1,
    Row1 is Row - 1,
    Row2 is Row + 1,
    Column1 is Column - 1,
    Neighbours = [  (Row1, Column1), (Row1, Column), 
                    (Row, Column1), 
                    (Row2, Column1), (Row2, Column)], !.

get_neighbours(NoRows, NoCols, Row, 0, Neighbours) :-
    NoRows >= 2,
    NoCols >= 2,
    Row =:= NoRows - 1,
    Row1 is Row - 1,
    Neighbours = [(Row1, 0),    (Row1, 1), 
                                (Row, 1)], !.

get_neighbours(NoRows, NoCols, Row, Column, Neighbours) :-
    NoRows >= 2,
    NoCols >= 3,
    Row =:= NoRows - 1,
    Column > 0,
    Column < NoCols - 1,
    Row1 is Row - 1,
    Column1 is Column - 1,
    Column2 is Column + 1,
    Neighbours = [  (Row1, Column1), (Row1, Column), (Row1, Column2), 
                    (Row, Column1),                  (Row, Column2)], !.

get_neighbours(NoRows, NoCols, Row, Column, Neighbours) :-
    NoRows >= 2,
    NoCols >= 2,
    Row =:= NoRows - 1,
    Column =:= NoCols - 1,
    Row1 is Row - 1,
    Column1 is Column - 1,
    Neighbours = [  (Row1, Column1), (Row1, Column), 
                    (Row, Column1)], !.


    /*
    * split_sequence\3
    * split_sequence(+Lista, -ListaDividida)
    * Brief: Função que separa uma lista em listas de elementos iguais
    * Input: Lista - Lista a ser dividida
    *        ListaDividida - Lista de listas composta por sequências de elementos iguais
    */
split_sequence([], []).
split_sequence([H|T], [H1|T1]) :-
    split_sequence(T, H, [H], H1, T1).

split_sequence([], _, L, L, []).
split_sequence([H|T], H, L, L1, T1) :-
    append(L, [H], L2),
    split_sequence(T, H, L2, L1, T1).
split_sequence([H|T], H1, L, L1, [L|T1]) :-
    H \= H1,
    split_sequence(T, H, [H], L1, T1).


    /*
    * count\3
    * count(+Lista, +Elemento, -N)
    * Brief: Função que conta o número de ocorrências de um elemento numa lista
    * Input: Lista - Lista a ser percorrida
    *        Elemento - Elemento a ser contado
    *        N - Número de ocorrências do elemento na lista
    */
count([],_,0).
count([H|T],H,N) :- !, count(T,H,N1), N is N1+1.
count([_|T],X,N) :- count(T,X,N).
:- use_module(library(lists)).

clear :- write('\e[2J').

%----------------------------------------------Input

read_number(X) :- read_number(X, 0).
read_number(X,X) :- peek_code(10), get_code(10), !.
read_number(X,Acc) :- 
    get_code(C), 
    C >= 48, 
    C =< 57, 
    NewAcc is Acc*10 + C - 48, 
    read_number(X,NewAcc).

read_until_between(Min, Max, Value) :-
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    Value >= Min,
    Value =< Max, !.
read_until_between(Min,Max,Value) :- read_until_between(Min,Max,Value).

read_until_match(Target, Value) :-
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    Value = Target, !.
read_until_match(Target, Value) :- read_until_match(Target, Value).

read_until_inside_list(List, Value) :-
    format("Please enter a number inside the list: ~w\n", [List]),
    read_number(Value),
    format("You have entered: ~d\n", [Value]),
    member(Value, List), !.
read_until_inside_list(List, Value) :- read_until_inside_list(List, Value).

%----------------------------------------------List

concat(List1, List2, List3) :-
    append(List1, List2, List3).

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


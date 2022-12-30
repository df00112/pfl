% a)
% //implement a map function receives a function, a first list, a second list and the result is a list of the results of the function applied to the elements of the first list, stored in the second list
mapL(_,[],[]).

mapL(Pred,[L|Ls],[R|Rs]) :-
    Goal =.. [Pred, L, R],
    Goal,
    mapL(Pred,Ls,Rs).

% b)
% //implement a foldL function
foldL(_, Start, [], Start).
foldL(Pred, Start, [L|Ls], Result) :-
    Goal =.. [Pred, Start, L, Temp],
    Goal,
    foldL(Pred, Temp, Ls, Result).

% c)
% //implement a separate function

separateL([], _, [], []).

separateL([L|Ls], Pred, [L|Ls1], Ls2) :-
    Goal =.. [Pred, L],
    Goal, !,
    separateL(Ls, Pred, Ls1, Ls2).

separateL([L|Ls], Pred, Ls1, [L|Ls2]) :-
    separateL(Ls, Pred, Ls1, Ls2).

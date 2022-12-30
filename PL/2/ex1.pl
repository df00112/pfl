% a) fatorial

fac(0,1).
fac(X, Y):- X > 0,

            N is X-1,
            fac(N, R),
            Y is R*X.

% verde nao altera resultado
% vermelho altera

immature(X):- adult(X), !, fail.
% vermelho pois bloackea a possibilidade de X ser immature
immature(X).
adult(X):- person(X), !, age(X, N), N >=18.
adult(X):- turtle(X), !, age(X, N), N >=50.
adult(X):- spider(X), !, age(X, N), N>=1.
adult(X):- bat(X), !, age(X, N), N >=5.
% vermelhas exceto a ultima 
% pois apenas verifica se X é person (com cut na person)
% person ou turtle (sem cut na person)
% person ou turtle ou spider (sem cuts na person e turtle)
% person ou turtle ou spider ou bat (sem cuts nas anteriores)

% logo todos cuts sao vermelhos (?)
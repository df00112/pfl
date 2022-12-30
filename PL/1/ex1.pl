% a)

% male(x). = x is male

male(frank).
male(jay).
male(javier).
male(merle).
male(phil).
male(joe).
male(cameron).
male(bo).
male(dylan).
male(alex).
male(luke).
male(rexford).
male(calhoun).
male(george).
male(mitchell).

% female(x). = x is female

female(grace).
female(claire).
female(dede).
female(gloria).
female(manny).
female(barb).
female(pameron).
female(lily).
female(haley).
female(poppy).

% parent(x,y). = x is parent of y
parent(grace, phil).
parent(frank, phil).

parent(dede, claire).
parent(dede, mitchell).
parent(jay, claire).
parent(jay, mitchell).

parent(jay, joe).
parent(gloria, joe).

parent(gloria, manny).
parent(javier, manny).

parent(barb, cameron).
parent(barb, pameron).
parent(merle, cameron).
parent(merle, pameron).

parent(phil, haley).
parent(claire, haley).
parent(phil, alex).
parent(claire, alex).
parent(phil, luke).
parent(claire, luke).


parent(mitchell, lily).
parent(cameron, lily).
parent(mitchell, rexford).
parent(cameron, rexford).

parent(pameron, calhoun).
parent(bo, calhoun).

parent(dylan, george).
parent(haley, george).
parent(dylan, poppy).
parent(haley, poppy).

% b) Usando o interpretador, obtenha respostas para as seguintes questões:

% i. A Haley é do sexo feminino?
% Answer: female(haley).

% ii. O Gil é do sexo masculino?
% Answer: male(gil).

% iii. O Frank é progenitor do Phil?
% Answer: parent(frank, phil).

% iv. Quem são os pais da Claire?
% cuidado com 'X' e usar ';' = OR para mais resultados
% Answer: parent(X, claire).

% v. Quem são os filhos da Gloria?
% Answer: parent(gloria, X).

% vi. Quem são os netos do Jay? 
% ',' = AND e '_X' para ocultar resultados de X
% Answer: parent(jay,X),parent(X,Y).

% vii. Quem são os avós da Lily?
% Answer: male(X),parent(X,_Y),parent(_Y,lily).

% viii. A Alex tem filhos?
% '_' = ANY
% Answer: parent(Alex, _).

% ix. Quem é filho do Jay, mas não da Gloria?
% '\+' negation
% Answer: parent(jay, X),\+parent(gloria, X).

% c) Escreva regras que permitam definir relações familiares mais complexas, como father/2,
% grandparent/2, grandmother/2, siblings/2, halfSiblings/2, cousins/2, uncle/2, ou outras.

% father(x,y) = x is father of y
father(X,Y):- male(X),parent(X,Y).

% mother(x,y) = x is mother of y
mother(X,Y):- female(X),parent(X,Y).

% grandparent(x,y) = x is grandparent of y
grandparent(X,Y):- parent(X,Z),parent(Z,Y).

% grandmother(x,y) = x is grandmother of y
grandmother(X,Y):- grandparent(X,Y),female(X).

% siblings(x,y) = x and y are siblings
siblings(X,Y):- father(A,X),mother(B,X),father(A,Y),mother(B,Y), X\=Y.

% halfSiblings(x,y) = x and y are halfSiblings

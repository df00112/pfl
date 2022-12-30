cargo(tecnico, eleuterio).
cargo(tecnico, juvenaldo).
cargo(analista, leonilde).
cargo(analista, marciliano).
cargo(engenheiro, osvaldo).
cargo(engenheiro, porfirio).
cargo(engenheiro, reginaldo).
cargo(supervisor, sisnando).
cargo(supervisor_chefe, gertrudes).
cargo(secretaria_exec, felismina).
cargo(diretor, asdrubal).
chefiado_por(tecnico, engenheiro).
chefiado_por(engenheiro, supervisor).
chefiado_por(analista, supervisor).
chefiado_por(supervisor, supervisor_chefe).
chefiado_por(supervisor_chefe, diretor).
chefiado_por(secretaria_exec, diretor).


% a) tranduzir para linguagem natural
% i.   | ?- chefiado_por(analista, X), cargo(X, sisnando).
% ii.  | ?- chefiado_por(tecnico, X), chefiado_por(X, Y).
% iii. | ?- cargo(J, P), chefiado_por(J, supervisor).
% iv.  | ?- chefiado_por(P, diretor), \+(cargo(P, felismina)).

% i.    qual o cargo que chefeia analista e que sisnando é responsável
% ii.   qual o cargo e quem é que chefeia os tecnicos
% iii.  qual o cargo e quem é que é chefiado por um supervisor
% iv.   qual o cargo que felismina não encarregada e que é chefiado por diretor

% b) resposta para a) i.
% supervisor? ;
% no

% c) Escreve regras para as seguintes questões:
% i. A pessoa X é chefe da pessoa Y?
% ii. As pessoas X e Y são chefiadas por pessoas com o mesmo cargo?
% iii. Quais os cargos que não são responsáveis por outros cargos?
% iv. Quem são as pessoas que não são chefiadas por ninguém?

% i. X é chefe do Y?
chefe(X,Y):- chefiado_por(CY, CX), cargo(CY, Y), cargo(CX, X).

% ii.   
b(X, Y):- cargo(CX, X), cargo(CY, Y), chefiado_por(CX, C), chefiado_por(CY, C).

% iii. 
nao_chefia(C):- cargo(_, X), \+chefiado_por(_,X).

% iv. ????
% cargo(A, X), \+ (chefiado_por(A,tecnico);chefiado_por(A,analista);chefiado_por(A,engenheiro);chefiado_por(A,supervisor);chefiado_por(A,supervisor_chefe);chefiado_por(A,secretaria_exec);chefiado_por(A,diretor)).

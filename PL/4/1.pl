% a)

:-dynamic male/1, female/1.

save_person(male, Name) :- assert(male(Name)),!.
save_person(female, Name) :- assert(female(Name)).

add_person :-   write('male or female?'),nl,
                read(Gender),nl,
                write('what is your name?'),nl, 
                read(Name),nl,
                save_person(Gender, Name).

% b)

:-dynamic parent/2.

add_parents(Person) :-  write('1st parent?'),nl,
                        read(P1),nl,
                        write('2nd parent?'),nl,
                        read(P2),nl,
                        assert(parent(P1, Person)),
                        assert(parent(P2, Person)).

% c)

remove_gender(Person) :- male(Person),
                         retract(male(Person)).
remove_gender(Person) :- female(Person),
                         retract(female(Person)).

remove_person :-    write('who to be removed?'),nl,
                    read(Person),nl,

                    remove_gender(Person),
                    retractall(parent(_,Person)),
                    retractall(parent(Person,_)).
menu_text(Text):-
    format('*~t~p~t*~75|~n', [Text]).

menu_empty_line:-
    format('*~t*~75|~n',[]).

menu_filled_line:-
    format('~`*t~75|~n',[]).

menu_option(Num, Text):-
    format('*~t~t~p ~p~t~t*~75|~n', [Num, Text]).

menu_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Freedom'),
    menu_empty_line, 
    menu_filled_line.
    
turn_p1_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Player 1\'s Turn'),
    menu_empty_line, 
    menu_filled_line.

turn_p2_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Player 2\'s Turn'),
    menu_empty_line, 
    menu_filled_line.

show_winner(Player):-
    format('*~tPlayer ~p won!~t*~75|~n', [Player]).
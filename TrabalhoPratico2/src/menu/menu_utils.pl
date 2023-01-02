    /*
    * menu_text\1
    * menu_text(+Text)
    * Brief: mostra o texto Text no centro do menu
    */
menu_text(Text):-
    format('*~t~p~t*~75|~n', [Text]).


    /*
    * menu_empty_line\0
    * Brief: mostra uma linha vazia no menu
    */
menu_empty_line:-
    format('*~t*~75|~n',[]).


    /*
    * menu_filled_line\0
    * Brief: mostra uma linha cheia no menu
    */
menu_filled_line:-
    format('~`*t~75|~n',[]).


    /*
    * menu_option\2
    * menu_option(+Num, +Text)
    * Brief: mostra a opcao Num com o texto Text no menu
    * Input: Num - numero da opcao
    *        Text - texto da opcao
    */
menu_option(Num, Text):-
    format('*~t~t~p ~p~t~t*~75|~n', [Num, Text]).


    /*
    * menu_header\0
    * Brief: mostra o cabecalho do menu
    */
menu_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Freedom'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * turn_p1_header\0
    * Brief: mostra o cabecalho do turno do jogador 1
    */
turn_p1_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Player 1\'s Turn'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * turn_p2_header\0
    * Brief: mostra o cabecalho do turno do jogador 2
    */
turn_p2_header:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Player 2\'s Turn'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * show_winner\1
    * show_winner(+Player)
    * Brief: mostra a mensagem do jogador que ganhou
    * Input: Player - carater do jogador que ganhou
    */
show_winner(Player):-
    format('*~tPlayer ~p won!~t*~75|~n', [Player]).
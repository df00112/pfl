    /*
    * view_size_menu\0
    * Brief: mostra o menu de escolha do tamanho do tabuleiro
    */
view_main_menu:-
    menu_header,
    menu_empty_line, 
    menu_text('Options'),
    menu_text('(Please type the number of one of the options below)'),
    menu_empty_line,
    menu_option('1.','Play'),
    menu_option('2.','Rules'),
    menu_option('0.','Exit'),
    menu_empty_line, 
    menu_filled_line.

    /*
    * view_rules\0
    * Brief: mostra o menu de regras do jogo
    */
view_rules:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('Rules'),
    menu_empty_line, 
    menu_filled_line, 
    menu_empty_line,
    menu_text(' --> Overview <-- '),
    menu_empty_line,
    menu_text('Freedom is a two-player abstract board game played on a square board'),
    menu_text('that was invented by Veljko Cirovic and Nebojsa Sankovic in 2010'),
    menu_empty_line,
    menu_text(' --> Board <-- '),
    menu_empty_line,
    menu_text('Freedom is played on a 10x10 square board'),
    menu_text('Other sizes may be used for faster or longer games'),
    menu_empty_line,
    menu_text(' --> Objective <-- '),
    menu_empty_line,
    menu_text('The win condition is to have more "live" stones than your opponent'),
    menu_text('A stone is "live" if it is part of line of '),
    menu_text('exactly 4 stones of the same color'),
    menu_empty_line,
    menu_text(' --> Play <-- '),
    menu_empty_line,
    menu_text('A game begins with an empty board.'),
    menu_text('Each player has an allocated color: White and Black.'),
    menu_text('White plays first, putting one white stone anywhere on the board'),
    menu_empty_line,
    menu_text('After this move players take turns placing their stones on empty cells'),
    menu_text('adjacent to the last opponent\'s stone. If all cells adjacent to the'),
    menu_text('last opponent\'s stone are occupied then the player gets the right'),
    menu_text('("freedom") to place his stone on any empty cell of the board.'),
    menu_empty_line,
    menu_text('The game ends when the board is filled with stones.'),
    menu_text('The last player has the right to pass on his last turn '),
    menu_text('(and leave the last cell empty)'),
    menu_text('if placing his stone reduces his score.'),
    menu_empty_line,
    menu_text('(Please type 0 to go back to the main menu)'),
    menu_option('0.', 'Back to Main Menu'),
    menu_empty_line,
    menu_filled_line.


    /*
    * view_play_menu\0
    * Brief: mostra o menu de escolha do modo de jogo
    */
view_play_menu:-
    menu_header,
    menu_empty_line, 
    menu_text('Modes'),
    menu_text('(Please type the number of one of the options below)'),
    menu_empty_line,
    menu_option('1.', 'Player vs Player'),
    menu_option('2.', 'Player vs Computer'),
    menu_option('3.', 'Computer vs Computer'),
    menu_option('0.', 'Back to Main Menu'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * view_difficulty_menu\0
    * Brief: mostra o menu de escolha da dificuldade do computador
    */
view_difficulty_menu:-
    menu_header, 
    menu_empty_line, 
    menu_text('Difficulty'),
    menu_text('(Please type the number of one of the options below)'),
    menu_empty_line,
    menu_option('1.', 'Easy'),
    menu_option('2.', 'Greedy'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * view_exit\0
    * Brief: mostra a mensagem de saida do jogo
    */
view_exit:-
    menu_filled_line, 
    menu_empty_line, 
    menu_text('See you next time!'),
    menu_empty_line, 
    menu_filled_line.


    /*
    * view_size_menu\0
    * Brief: mostra o menu de escolha do tamanho do tabuleiro
    */
view_size_menu:-
    menu_header,
    menu_empty_line, 
    menu_text('Board Size'),
    menu_text('(Please enter the size of the board you want to play on)'),
    menu_empty_line, 
    menu_filled_line.
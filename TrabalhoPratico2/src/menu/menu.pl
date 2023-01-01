    /*
    * main_menu\0
    * Brief: main menu do jogo
    */
main_menu:-
    clear, nl,
    view_main_menu,
    read_until_between(0,2,Option),
    main_menu_option(Option).

    /*
    * main_menu_option\1
    * main_menu_option(1)
    * Brief: Opção 1 escolhida no menu principal, vai para a secção de escolha do tamanho do tabuleiro
    */
main_menu_option(1):-
    size_menu.

    /*
    * main_menu_option\1
    * main_menu_option(2)
    * Brief: Opção 2 escolhida no menu principal, vai para a secção de regras do jogo
    */
main_menu_option(2):-
    view_rules,
    read_until_match(0,Option),
    rules_option(Option).

    /*
    * main_menu_option\1	
    * main_menu_option(0)
    * Brief: Opção 0 escolhida no menu principal, sai do jogo
    */
main_menu_option(0):-
    view_exit.

%----------------------------------------------
    /*
    * rules_option\1
    * rules_option(0)
    * Brief: Opção 0 escolhida na secção de regras, volta para o menu principal
    */
rules_option(0):- main_menu.

%----------------------------------------------

    /*
    * size_menu\0
    * Brief: menu onde será escolhido o tamanho do tabuleiro
    */
size_menu:- 
    clear, nl,
    view_size_menu,
    write('Please enter the size of the board (4-12)'), nl,
    write('Number of rows: '), nl,
    read_until_between(4,12,Rows), nl,
    write('Number of columns: '), nl,
    read_until_between(4,12,Cols), nl,
    play_menu(Rows, Cols).

%----------------------------------------------
    /*
    * play_menu\2
    * play_menu(Rows, Cols)
    * Brief: menu onde será escolhido o modo de jogo
    * Input: Rows - número de linhas do tabuleiro
    *        Cols - número de colunas do tabuleiro
    */
play_menu(Rows, Cols):-
    clear, nl,
    view_play_menu,
    read_until_between(0,3,Option),
    play_menu_option(Rows, Cols, Option).

    /* 
    * play_menu_option\3
    * play_menu_option(Rows, Cols, Option)
    * Brief: Opção 0 escolhida no menu de modo de jogo, volta para o menu de escolha do tamanho do tabuleiro
    * Input: Rows - número de linhas do tabuleiro
    *        Cols - número de colunas do tabuleiro
    *        Option - opção escolhida no menu de modo de jogo
    */
% Back to main menu
play_menu_option(_, _, 0):- 
    main_menu.
% H vs H
play_menu_option(Rows, Cols, 1):- 
    initiate_game(Rows, Cols, 0, 0).
% H vs PC
play_menu_option(Rows, Cols, 2):-
    difficulty_menu2(Rows, Cols, 2).
% PC vs PC
play_menu_option(Rows, Cols, 3):-
    difficulty_menu3(Rows, Cols, 3).

%----------------------------------------------
    /*
    * difficulty_menu2\3
    * difficulty_menu2(Rows, Cols, 2)
    * Brief: menu onde será escolhido a dificuldade do PC
    * Input: Rows - número de linhas do tabuleiro
    *        Cols - número de colunas do tabuleiro
    *        2 - opção escolhida no menu de modo de jogo
    */
difficulty_menu2(Rows, Cols, 2):-
    view_difficulty_menu,
    read_until_between(1,2,Difficulty1),
    initiate_game(Rows, Cols, 0, Difficulty1).

%----------------------------------------------
    /*
    * difficulty_menu3\3
    * difficulty_menu3(Rows, Cols, 3)
    * Brief: menu onde será escolhido a dificuldade dos 2 PCs
    * Input: Rows - número de linhas do tabuleiro
    *        Cols - número de colunas do tabuleiro
    *        3 - opção escolhida no menu de modo de jogo
    */
difficulty_menu3(Rows, Cols, 3):-
    view_difficulty_menu,
    write('PC1\' difficulty: '), nl,
    read_until_between(1,2,Difficulty1),
    write('PC2\' difficulty: '), nl,
    read_until_between(1,2,Difficulty2),
    initiate_game(Rows, Cols, Difficulty1, Difficulty2).
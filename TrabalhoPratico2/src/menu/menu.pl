% initial menu
main_menu:-
    clear,
    view_main_menu,
    read_until_between(0,2,Option),
    main_menu_option(Option).

% size
main_menu_option(1):-
    size_menu.
% rules
main_menu_option(2):-
    view_rules,
    read_until_match(0,Option),
    rules_option(Option).
% exit
main_menu_option(0):-
    view_exit.

%----------------------------------------------
% menu in case of option 2 was selected in mainMenu
rules_option(0):- main_menu.

%----------------------------------------------
% menu that asks for the size of the board before starting the game
size_menu:- 
    clear,
    view_size_menu,
    write('Number of rows: '), nl,
    read_until_inside_list([4,5,6,7,8,9,10,11,12],Rows), nl,
    write('Number of columns: '), nl,
    read_until_inside_list([4,5,6,7,8,9,10,11,12],Cols), nl,
    play_menu(Rows, Cols).

%----------------------------------------------
% menu that asks for the mode of the game before starting the game
play_menu(Rows, Cols):-
    clear,
    view_play_menu,
    read_until_between(0,3,Option),
    play_menu_option(Rows, Cols, Option).

% back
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
% menu in case of options 2 or 3 was selected in play_menu
% if mode is 2, then ask for difficulty of PC1
% if mode is 3, then ask for difficulty of PC1 and PC2
difficulty_menu2(Rows, Cols, 2):-
    view_difficulty_menu,
    read_until_between(0,2,Difficulty1),
    difficulty_menu_option2(Rows, Cols, Difficulty1).

difficulty_menu_option2(_, _, 0):- main_menu.

difficulty_menu_option2(Rows, Cols, Difficulty1):- 
    print('Diff1: '), print(Difficulty1), nl,
    initiate_game(Rows, Cols, 0, 1).

difficulty_menu3(Rows, Cols, 3):-
    view_difficulty_menu,
    write('PC1\' difficulty: '), nl,
    read_until_between(0,2,Difficulty1),
    write('PC2\' difficulty: '), nl,
    read_until_between(0,2,Difficulty2),
    difficulty_menu_option3(Rows, Cols, Difficulty1, Difficulty2).

% Back
difficulty_menu_option3(_, _, 0, _):- main_menu.
% Back
difficulty_menu_option3(_, _, _, 0):- main_menu.

difficulty_menu_option3(Rows, Cols, 3, Difficulty1, Difficulty2):- 
    print('Diff1: '), print(Difficulty1), nl,
    print('Diff2: '), print(Difficulty2), nl,
    initiate_game(Rows, Cols, Difficulty1, Difficulty2).


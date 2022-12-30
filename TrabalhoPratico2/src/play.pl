:- use_module(library(lists)).
:- use_module(library(random)).
:- use_module(library(system)).

:- consult('utils.pl').

:- consult('menu/menu_utils.pl').
:- consult('menu/menu_view.pl').
:- consult('menu/menu.pl').

:- consult('board/board_utils.pl').
:- consult('board/board_view.pl').
:- consult('board/board.pl').

:- consult('freedom/freedom.pl').
:- consult('freedom/freedom_utils.pl').

play:- main_menu.

test:-
    create_board(10, 10, B),
    view_board((B,2,[])), %ask for input
    get_cell(B, 0, 0, Cell),
    write(Cell), nl,
    change_cell(B, 0, 0, 'w', NewB),
    view_board((NewB,2,[])),
    change_cell(NewB, 0, 1, 'b', NewGameState),
    get_cell(NewGameState, 0, 1, Cell2),
    write(Cell2), nl,
    view_board((NewGameState,2,[])).
    %then next turn

test_valid_moves:-
    create_board(10, 10, B),
    change_cell(B, 0, 0, 'w', New),
    change_cell(New, 0, 1, 'w', NewB),
    change_cell(NewB, 1, 0, 'w', NewB2),
    change_cell(NewB2, 1, 1, 'w', NewB3),
    view_board((NewB3,1,[0,0,'w'])),
    valid_moves((NewB3,2,[0,0,'w']), 'b', ValidMoves),
    print(ValidMoves).
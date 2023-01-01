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

    /*
    * play\0
    * Brief: Inicializa o jogo
    */
play:- main_menu.
% a)
print_n(_, 0).
print_n(S, N) :- N > 0,
                      NewN is N-1,
                      write(S),
                      print_n(S, NewN).


% b)

print_string("").
print_string([Code | T]) :- char_code(Char, Code),
                            write(Char),
                            print_string(T).

print_text(Text, Symbol, Padding) :- write(Symbol),
                                     print_n(' ', Padding),
                                     print_string(Text),
                                     print_n(' ', Padding),
                                     write(Symbol).

% c)

print_banner_edge(Text, Symbol, Padding) :- length(Text, Len),
                                            Width is Len + Padding*2 + 2,
                                            print_n(Symbol, Width).

print_banner_empty(Text, Symbol, Padding) :- length(Text, Len),
                                             NSpaces is Len + Padding*2,
                                             write(Symbol),
                                             print_n(' ', NSpaces),
                                             write(Symbol).


print_banner(Text, Symbol, Padding) :- Padding >= 0,
                                       print_banner_edge(Text, Symbol, Padding), nl,
                                       print_banner_empty(Text, Symbol, Padding), nl,
                                       print_text(Text, Symbol, Padding), nl,
                                       print_banner_empty(Text, Symbol, Padding), nl,
                                       print_banner_edge(Text, Symbol, Padding).

% d)

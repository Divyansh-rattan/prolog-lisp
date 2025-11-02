% ---------- Tic Tac Toe in Prolog ----------
% Run with: ?- play.

% Represent the board as a list of 9 cells:
% [C1,C2,C3,C4,C5,C6,C7,C8,C9]
% Each cell is either 'x', 'o', or ' ' (empty space)

% ---------- Start the game ----------
play :-
    StartBoard = [' ',' ',' ',' ',' ',' ',' ',' ',' '],
    display_board(StartBoard),
    play_game(StartBoard, x).

% ---------- Main game loop ----------
play_game(Board, Player) :-
    ( winner(Board, Winner) ->
        format('~nGame over! ~w wins!~n', [Winner])
    ; full(Board) ->
        write('~nGame over! It\'s a draw!~n')
    ; move(Player, Board, NewBoard),
      display_board(NewBoard),
      switch_player(Player, Next),
      play_game(NewBoard, Next)
    ).

% ---------- Display the board ----------
display_board([A,B,C,D,E,F,G,H,I]) :-
    format('~n ~w | ~w | ~w~n', [A,B,C]),
    write('-----------'), nl,
    format(' ~w | ~w | ~w~n', [D,E,F]),
    write('-----------'), nl,
    format(' ~w | ~w | ~w~n', [G,H,I]).

% ---------- Player move ----------
move(Player, Board, NewBoard) :-
    format('~n~w\'s turn. Enter position (1–9): ', [Player]),
    read(Pos),
    nth1(Pos, Board, Cell),
    ( Cell = ' ' ->
        replace(Board, Pos, Player, NewBoard)
    ; write('Cell occupied! Try again.'), nl,
      move(Player, Board, NewBoard)
    ).

% ---------- Replace element in list ----------
replace([_|T], 1, X, [X|T]).
replace([H|T], I, X, [H|R]) :-
    I > 1, I1 is I - 1,
    replace(T, I1, X, R).

% ---------- Check for win ----------
winner(Board, Player) :-
    win_pos(A,B,C),
    nth1(A, Board, Player),
    nth1(B, Board, Player),
    nth1(C, Board, Player),
    Player \= ' '.

% All winning positions (rows, columns, diagonals)
win_pos(1,2,3).
win_pos(4,5,6).
win_pos(7,8,9).
win_pos(1,4,7).
win_pos(2,5,8).
win_pos(3,6,9).
win_pos(1,5,9).
win_pos(3,5,7).

% ---------- Check if board is full ----------
full(Board) :- \+ member(' ', Board).

% ---------- Switch player ----------
switch_player(x, o).
switch_player(o, x).

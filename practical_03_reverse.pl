% ============================================================
% Practical 3 — List Reversal
% reverse_list(L, R): R is the reverse of L.
% (Named reverse_list to avoid clash with built-in reverse/2)
% ============================================================

% Helper: accumulator-based reversal
rev_acc([], Acc, Acc).
rev_acc([H|T], Acc, R) :-
    rev_acc(T, [H|Acc], R).

% Public predicate — starts accumulator as []
reverse_list(L, R) :-
    rev_acc(L, [], R).

% ---- Sample queries ----
% ?- reverse_list([1,2,3,4,5], R).
% ?- reverse_list([], R).
% ?- reverse_list([a], R).

:- initialization(main).

main :-
    reverse_list([1,2,3,4,5], R),
    write(R),
    nl.

% ============================================================
% Practical 15 — Delete Element at Nth Position (1-based)
% delete_at(N, L, R): R is L with the element at position N removed.
% (Named delete_at to avoid clash with built-in delete/3)
% ============================================================

% Base case: remove the head when N = 1
delete_at(1, [_|T], T).

% Recursive case: keep head, decrement position counter
delete_at(N, [H|T], [H|R]) :-
    N > 1,
    N1 is N - 1,
    delete_at(N1, T, R).

% ---- Sample queries ----
% ?- delete_at(1, [10,20,30,40], R).
% ?- delete_at(2, [10,20,30,40], R).
% ?- delete_at(4, [10,20,30,40], R).


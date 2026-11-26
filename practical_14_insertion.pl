% ============================================================
% Practical 14 — Insert at Nth Position (1-based)
% insert(I, N, L, R): R is L with element I inserted at position N.
% ============================================================

% Base case: insert at position 1 — prepend I to L
insert(I, 1, L, [I|L]).

% Recursive case: advance one position, keep head
insert(I, N, [H|T], [H|R]) :-
    N > 1,
    N1 is N - 1,
    insert(I, N1, T, R).

% ---- Sample queries ----
% ?- insert(9, 1, [1,2,3,4], R).
% ?- insert(9, 2, [1,2,3,4], R).
% ?- insert(9, 5, [1,2,3,4], R).


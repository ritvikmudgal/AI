% ============================================================
% Practical 9 — Multiplication via Repeated Addition
% multi(N1, N2, R): R = N1 * N2 (non-negative integers)
% Implements multiplication as repeated addition, without *.
% ============================================================

% Base case: multiplying by 0 gives 0
multi(_, 0, 0) :- !.

% Recursive case: N1 * N2 = N1 + N1 * (N2 - 1)
multi(N1, N2, R) :-
    N2 > 0,
    N2_1 is N2 - 1,
    multi(N1, N2_1, R1),
    R is R1 + N1.

% ---- Sample queries ----
% ?- multi(4, 5, R).
% ?- multi(0, 7, R).
% ?- multi(6, 1, R).


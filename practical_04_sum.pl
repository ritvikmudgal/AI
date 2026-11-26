% ============================================================
% Practical 4 — Sum of Two Numbers
% add(X, Y, Sum): Sum is the arithmetic sum of X and Y.
% ============================================================

add(X, Y, Sum) :-
    number(X),
    number(Y),
    Sum is X + Y.

% ---- Sample queries ----
% ?- add(3, 5, S).
% ?- add(-4, 10, S).
% ?- add(2.5, 3.5, S).


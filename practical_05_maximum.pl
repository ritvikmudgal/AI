% ============================================================
% Practical 5 — Maximum of Two Numbers
% max(X, Y, M): M is the maximum of X and Y.
% ============================================================

max(X, Y, X) :-
    X >= Y.

max(X, Y, Y) :-
    Y > X.

% ---- Sample queries ----
% ?- max(10, 20, M).
% ?- max(50, 30, M).
% ?- max(7, 7, M).


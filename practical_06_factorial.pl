% ============================================================
% Practical 6 — Factorial
% factorial(N, F): F is the factorial of N.
% Supports non-negative integers only.
% ============================================================

% Guard against negative input
factorial(N, _) :-
    N < 0,
    write('Error: factorial is not defined for negative numbers.'), nl,
    fail.

% Base case: 0! = 1
factorial(0, 1) :- !.

% Recursive case: N! = N * (N-1)!
factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

% ---- Sample queries ----
% ?- factorial(0, F).
% ?- factorial(5, F).
% ?- factorial(10, F).


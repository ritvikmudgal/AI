% ============================================================
% Practical 8 — Power (Exponentiation)
% power(Num, Pow, Ans): Ans = Num ^ Pow
% Supports non-negative integer exponents.
% ============================================================

% Base case: anything to the power 0 is 1
power(_, 0, 1) :- !.

% Recursive case
power(Num, Pow, Ans) :-
    Pow > 0,
    Pow1 is Pow - 1,
    power(Num, Pow1, Ans1),
    Ans is Num * Ans1.

% ---- Sample queries ----
% ?- power(2, 0, A).
% ?- power(2, 10, A).
% ?- power(3, 4, A).


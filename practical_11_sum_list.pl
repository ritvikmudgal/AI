% ============================================================
% Practical 11 — Sum of List Elements
% sumlist(L, S): S is the sum of all elements in list L.
% ============================================================

% Base case: sum of empty list is 0
sumlist([], 0).

% Recursive case: sum = head + sum of tail
sumlist([H|T], S) :-
    sumlist(T, S1),
    S is H + S1.

% ---- Sample queries ----
% ?- sumlist([1,2,3,4,5], S).
% ?- sumlist([], S).
% ?- sumlist([10, -3, 7], S).


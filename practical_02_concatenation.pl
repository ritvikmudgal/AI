% ============================================================
% Practical 2 — List Concatenation
% conc(L1, L2, L3): L3 is L1 appended with L2.
% ============================================================

% Base case: concatenating an empty list with L2 gives L2.
conc([], L2, L2).

% Recursive case: take the head of L1, recurse on the tail.
conc([H|T], L2, [H|L3]) :-
    conc(T, L2, L3).

% ---- Sample queries ----
% ?- conc([1,2,3], [4,5,6], R).
% ?- conc([], [a,b,c], R).
% ?- conc([hello], [world], R).


% ============================================================
% Practical 13 — Maximum Element in a List
% maxlist(L, M): M is the maximum element in non-empty list L.
% ============================================================

% Base case: single-element list — maximum is that element
maxlist([X], X).

% Recursive case: compare head with max of tail
maxlist([H|T], M) :-
    maxlist(T, M1),
    (H > M1 -> M = H ; M = M1).

% ---- Sample queries ----
% ?- maxlist([3,1,4,1,5,9,2,6], M).
% ?- maxlist([7], M).
% ?- maxlist([-5,-1,-8,-2], M).


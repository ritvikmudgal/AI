% ============================================================
% Practical 10 — List Membership
% memb(X, L): succeeds if X is a member of list L.
% ============================================================

% Base case: X is the head of the list
memb(X, [X|_]).

% Recursive case: X is somewhere in the tail
memb(X, [_|T]) :-
    memb(X, T).

% ---- Sample queries ----
% ?- memb(3, [1,2,3,4]).
% ?- memb(5, [1,2,3,4]).
% ?- memb(a, [a,b,c]).


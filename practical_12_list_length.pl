% ============================================================
% Practical 12 — Even and Odd Length Lists
% evenlength(List): true if List has even number of elements.
% oddlength(List) : true if List has odd number of elements.
% ============================================================

% evenlength: empty list has even (0) length
evenlength([]).

% evenlength: strip two elements at a time
evenlength([_,_|T]) :-
    evenlength(T).

% oddlength: a single-element list has odd length
oddlength([_]).

% oddlength: strip two elements at a time
oddlength([_,_|T]) :-
    oddlength(T).

% ---- Sample queries ----
% ?- evenlength([1,2,3,4]).
% ?- oddlength([1,2,3]).
% ?- evenlength([]).
% ?- oddlength([a]).


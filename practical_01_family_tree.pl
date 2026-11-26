% Practical 1: Family tree and family relationships
% Run: swipl 01_family_tree.pl   then try the queries below
%   ?- father(F, rahul).      ?- sibling(X, mohan).     ?- grandparent(G, rahul).
%   ?- uncle(U, rahul).       ?- cousin(X, rahul).      ?- ancestor(A, rahul).

male(ramesh). male(mohan). male(anil). male(rahul). male(kiran).
female(sita). female(rekha). female(priya). female(neha).

parent(ramesh, mohan). parent(sita, mohan).
parent(ramesh, anil).  parent(sita, anil).
parent(mohan, rahul).  parent(rekha, rahul).
parent(mohan, neha).   parent(rekha, neha).
parent(anil, kiran).   parent(priya, kiran).

father(F, C)      :- parent(F, C), male(F).
mother(M, C)      :- parent(M, C), female(M).
sibling(X, Y)     :- father(F, X), father(F, Y), X \== Y.
grandparent(G, C) :- parent(G, P), parent(P, C).
uncle(U, N)       :- parent(P, N), sibling(U, P), male(U).
aunt(A, N)        :- parent(P, N), sibling(A, P), female(A).
cousin(X, Y)      :- parent(P, X), parent(Q, Y), sibling(P, Q).
ancestor(A, D)    :- parent(A, D).
ancestor(A, D)    :- parent(A, X), ancestor(X, D).

main :-
    father(F, rahul),
    write('Father of rahul: '), write(F), nl.

:- initialization(main).
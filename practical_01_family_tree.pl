% ============================================================
% Practical 1 — Family Tree
% Demonstrates facts and rules for family relationships.
%
% Family structure:
%   Generation 1: tom (m) + kate (f)
%   Generation 2: bob (m) + mary (f), liz (f) + jim (m)
%   Generation 3: john (m), pat (f)   [children of bob+mary]
%                 peter (m), paul (m), susan (f) [children of liz+jim]
%
% Textual tree:
%
%         tom ─── kate
%        /            \
%      bob ─── mary   liz ─── jim
%     /    \          /   |   \
%   john   pat    peter  paul  susan
%
% ============================================================

% ---- FACTS : gender ----
male(tom).
male(bob).
male(jim).
male(john).
male(peter).
male(paul).

female(kate).
female(liz).
female(mary).
female(pat).
female(susan).

% ---- FACTS : parent(Parent, Child) ----
% Generation 1 → 2
parent(tom,  bob).
parent(tom,  liz).
parent(kate, bob).
parent(kate, liz).

% Generation 2 → 3
parent(bob,  john).
parent(bob,  pat).
parent(mary, john).
parent(mary, pat).

parent(liz, peter).
parent(liz, paul).
parent(liz, susan).
parent(jim, peter).
parent(jim, paul).
parent(jim, susan).

% ---- RULES ----

% father(Father, Child)
father(F, C) :-
    parent(F, C),
    male(F).

% mother(Mother, Child)
mother(M, C) :-
    parent(M, C),
    female(M).

% grandparent(Grandparent, Grandchild)
grandparent(GP, GC) :-
    parent(GP, P),
    parent(P,  GC).

% grandfather(GF, GC)
grandfather(GF, GC) :-
    grandparent(GF, GC),
    male(GF).

% grandmother(GM, GC)
grandmother(GM, GC) :-
    grandparent(GM, GC),
    female(GM).

% grandchild(GC, GP)
grandchild(GC, GP) :-
    grandparent(GP, GC).

% sibling(X, Y) — share at least one common parent, different people
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% brother(X, Y) — X is a brother of Y
brother(X, Y) :-
    sibling(X, Y),
    male(X).

% sister(X, Y) — X is a sister of Y
sister(X, Y) :-
    sibling(X, Y),
    female(X).

% uncle(U, C) — U is uncle of C (brother of a parent)
uncle(U, C) :-
    parent(P, C),
    brother(U, P).

% aunt(A, C) — A is aunt of C (sister of a parent)
aunt(A, C) :-
    parent(P, C),
    sister(A, P).

% cousin(X, Y) — share a grandparent, different parents
cousin(X, Y) :-
    grandparent(GP, X),
    grandparent(GP, Y),
    \+ sibling(X, Y),
    X \= Y.

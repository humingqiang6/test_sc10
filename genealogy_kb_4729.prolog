% База знаний о семье (Family Knowledge Base)

% Предикаты для родителей
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(bob, dan).
parent(bob, eve).
parent(carol, frank).
parent(john, dan).
parent(john, eve).
parent(lisa, frank).

% Предикаты для бабушек и дедушек
grandparent(alex, dan).
grandparent(alex, eve).
grandparent(alex, frank).
grandparent(betty, dan).
grandparent(betty, eve).
grandparent(betty, frank).

% Предикаты для братьев и сестер
sibling(bob, carol).
sibling(carol, bob).
sibling(dan, eve).
sibling(eve, dan).

% Предикаты для мужчин
male(alex).
male(bob).
male(dan).
male(frank).
male(john).

% Предикаты для женщин
female(betty).
female(carol).
female(eve).
female(lisa).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandfather(X, Y) :- grandparent(X, Y), male(X).
grandmother(X, Y) :- grandparent(X, Y), female(X).
brother(X, Y) :- sibling(X, Y), male(X), X \= Y.
sister(X, Y) :- sibling(X, Y), female(X), X \= Y.
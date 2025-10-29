% База фактов о семье (Family Facts Database)

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(pavel, maria).
parent(pavel, ivan).
parent(maria, dmitry).
parent(maria, elena).
parent(ivan, oleg).
parent(ivan, svetlana).
parent(ivan, andrey).
parent(natalia, dmitry).
parent(natalia, elena).
parent(ekaterina, oleg).
parent(ekaterina, svetlana).
parent(ekaterina, andrey).
parent(dmitry, alex).
parent(dmitry, tanya).
parent(olga, alex).
parent(olga, tanya).

% Предикаты для бабушек и дедушек
grandparent(anna, dmitry).
grandparent(anna, elena).
grandparent(anna, oleg).
grandparent(anna, svetlana).
grandparent(anna, andrey).
grandparent(pavel, dmitry).
grandparent(pavel, elena).
grandparent(pavel, oleg).
grandparent(pavel, svetlana).
grandparent(pavel, andrey).

% Предикаты для братьев и сестер
sibling(maria, ivan).
sibling(ivan, maria).
sibling(dmitry, elena).
sibling(elena, dmitry).
sibling(oleg, svetlana).
sibling(oleg, andrey).
sibling(svetlana, andrey).
sibling(svetlana, oleg).
sibling(andrey, oleg).
sibling(andrey, svetlana).

% Предикаты для мужчин
male(pavel).
male(ivan).
male(dmitry).
male(oleg).
male(andrey).
male(alex).

% Предикаты для женщин
female(anna).
female(maria).
female(elena).
female(sveta).
female(natalia).
female(ekaterina).
female(olga).
female(tanya).

% Предикаты для супругов
spouse(anna, pavel).
spouse(pavel, anna).
spouse(maria, natalia).
spouse(natalia, maria).
spouse(ivan, ekaterina).
spouse(ekaterina, ivan).
spouse(dmitry, olga).
spouse(olga, dmitry).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandfather(X, Y) :- grandparent(X, Y), male(X).
grandmother(X, Y) :- grandparent(X, Y), female(X).
brother(X, Y) :- sibling(X, Y), male(X), X \= Y.
sister(X, Y) :- sibling(X, Y), female(X), X \= Y.
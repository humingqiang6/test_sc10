% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(сергей).
male(алексей).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родительские отношения
parent(иван, пётр).
parent(иван, анна).
parent(мария, пётр).
parent(мария, анна).
parent(пётр, сергей).
parent(пётр, екатерина).
parent(ольга, сергей).
parent(ольга, екатерина).
parent(андрей, алексей).
parent(татьяна, алексей).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).

% Брат и сестра
brother(Brother, Sibling) :- male(Brother), parent(Parent, Brother), parent(Parent, Sibling), Brother \= Sibling.
sister(Sister, Sibling2) :- female(Sister), parent(Parent, Sister), parent(Parent, Sibling2), Sister \= Sibling2.

% Дедушка и бабушка
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, Parent), parent(Parent, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, Parent), parent(Parent, Grandchild).

% Дядя и тётя
uncle(Uncle, NieceNephew) :- male(Uncle), parent(Parent, NieceNephew), brother(Uncle, Parent).
aunt(Aunt, NieceNephew) :- female(Aunt), parent(Parent, NieceNephew), sister(Aunt, Parent).
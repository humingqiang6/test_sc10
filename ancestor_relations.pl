% 定义父子/父女关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, jack).
parent(tom, ann).
parent(tom, bob).
parent(lisa, sam).
parent(jack, amy).

% 定义祖父关系
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（即祖父母关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义男性
male(john).
male(tom).
male(jack).
male(bob).
male(sam).

% 定义女性
female(mary).
female(lisa).
female(ann).
female(amy).
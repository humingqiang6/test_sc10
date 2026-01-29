% 定义父子关系
parent(john, mary).
parent(john, david).
parent(mary, lisa).
parent(mary, tom).
parent(david, ann).
parent(david, bob).

% 祖父关系：X是Y的祖父，如果X是Z的父亲且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 祖母关系：X是Y的祖母，如果X是Z的母亲且Z是Y的母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 祖孙关系：X是Y的祖父或祖母
grandparent(X, Y) :-
    grandfather(X, Y);
    grandmother(X, Y).

% 性别定义
male(john).
male(david).
male(tom).
male(bob).
female(mary).
female(lisa).
female(ann).

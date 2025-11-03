% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系的规则
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义祖父关系（男性祖父母）
grandfather(X, Z) :- 
    grandparent(X, Z), 
    male(X).

% 定义祖母关系（女性祖父母）
grandmother(X, Z) :- 
    grandparent(X, Z), 
    female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
male(pat).

female(ann).
female(liz).

% 查询示例:
% ?- grandparent(tom, liz).  % true
% ?- grandparent(tom, jim).  % true
% ?- grandparent(bob, jim).  % false
% ?- grandfather(tom, liz).  % true (如果tom是男性)
% ?- grandmother(X, liz).    % X = (如果存在女性祖先)
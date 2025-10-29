% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分的话）
% 可以添加性别信息来区分祖父和祖母

% 定义祖先关系（更一般的概念）
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 测试查询示例:
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, jim).  % 应该返回 true
% ?- grandparent(bob, pat).  % 应该返回 false
% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（更通用的版本，可以处理任意代数的祖先）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :- grandparent(X, Z).

% 定义曾祖父母关系（如果需要三代关系）
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).
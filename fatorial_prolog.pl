% Regra recursiva para cálculo de fatorial em Prolog

% Caso base: 0! = 1
fatorial(0, 1).

% Caso recursivo: n! = n * (n-1)!
fatorial(N, Resultado) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, SubResultado),
    Resultado is N * SubResultado.

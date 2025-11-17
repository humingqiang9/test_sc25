% Prolog predicate to check if a number is even
is_even(X) :-
    X mod 2 =:= 0.

% Alternative implementation using recursion (for non-negative integers)
% is_even(0).
% is_even(X) :- X > 1, Y is X - 2, is_even(Y).
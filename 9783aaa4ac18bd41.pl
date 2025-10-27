% Prolog predicate to check if a number is even
is_even(X) :-
    integer(X),
    X mod 2 =:= 0.
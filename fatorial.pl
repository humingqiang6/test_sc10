% Base case: factorial of 0 is 1
fatorial(0, 1).

% Recursive case: factorial(N) = N * factorial(N-1)
fatorial(N, Result) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, SubResult),
    Result is N * SubResult.
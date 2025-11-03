-module(random_power).
-export([power/2]).

% Base case: any number to the power of 0 is 1
power(_, 0) ->
    1;
% Base case: any number to the power of 1 is itself
power(Base, 1) ->
    Base;
% Recursive case for positive exponents
power(Base, Exp) when Exp > 0 ->
    Base * power(Base, Exp - 1);
% Recursive case for negative exponents
power(Base, Exp) when Exp < 0 ->
    1 / power(Base, -Exp).
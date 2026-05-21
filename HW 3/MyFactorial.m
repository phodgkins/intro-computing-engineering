function nFactorial = MyFactorial(n)
% Calculates the factorial of the input integer
% n = integer input
% nFactorial = the integer output of the calculated Factorial
% i = counting variable; intialized at n

i = n;

isInteger = (n == floor(n));

if (n == 0) || (n == 1)
    nFactorial = 1;
elseif (n < 0) || (isInteger == 0)
    nFactorial = NaN;
else
    while i >= 2
        n = n * (i-1);
        nFactorial = n;
        i = i - 1;
    end
end



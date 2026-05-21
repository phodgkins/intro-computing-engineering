function estSqrt= ApproxSqrt(a,tol)
% function estSqrt= ApproxSqrt(a,tol)

% function approximates the square root until the absolute error is below
% the tolerance level tol

% error = the initial error is 1, as for error calculations being above
% 1 is too high to deem it an acceptable error

% we have to intialize our guess for the estimate of the sqaure root in
% order for the function to work. A safe estimate is the number itself

oldGuess = a;
error = 1;

if isreal(a) && a < 0
    a = a * -1; 
    while error >= tol
        estSqrt = ((oldGuess + (a / oldGuess)) / 2);
        error = ((abs(oldGuess - estSqrt)) / abs(oldGuess));
        oldGuess = estSqrt;
    end
    estSqrt = estSqrt * -1j;
elseif (a > 0)
    while error >= tol
        estSqrt = ((oldGuess + (a / oldGuess)) / 2);
        error = ((abs(oldGuess - estSqrt)) / abs(oldGuess));
        oldGuess = estSqrt;
    end
elseif isreal(a) == 0
    while error >= tol
        estSqrt = ((oldGuess + (a / oldGuess)) / 2);
        error = ((abs(oldGuess - estSqrt)) / abs(oldGuess));
        oldGuess = estSqrt;
    end
else
    estSqrt = 0;
end
    

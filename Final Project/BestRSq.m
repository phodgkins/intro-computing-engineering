function [trueRSq, bestFitIndex] = BestRSq(rSqVector)
% This function finds the largest rSquared value from the vector
% of rSquared values and returns that rSquared value and its index
% in the rSqVector

% save the number of iterations the loop must make based on the 
% length of rSqVector (for this program, the number should always
% be 22, but for future uses the number of iterations is a 
% changeable variable)

numIterations = length(rSqVector);

% initialize the value of trueRSq to 0, the worst possible value
% for a fit

trueRSq = 0;

% Loop through the vector to find the largest rSq value
% Also checks that the rSq value is <= 1

for n = 1:numIterations
    if ((rSqVector(n) > trueRSq) && (rSqVector(n) <= 1))
        trueRSq = rSqVector(n);
        bestFitIndex = n;
    end
end

end

function sSum = SeriesSum2(n,p)
% Calculates the sum of the series with the general expression 1/n^p

numerator = [n:-1:1];
denominator = [1:n].^p;
sSum = sum(numerator ./ denominator)


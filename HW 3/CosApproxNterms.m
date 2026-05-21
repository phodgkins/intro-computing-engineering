function cosx = CosApproxNterms(x,nTerms)
% CosApproxNterms - approximates the value of cos (x) to a certain # of
% terms.
% x = integer input for the cos function
% positives = variable calculation of the positive terms of the summation
% estimation for cos (i.e the odd terms), intitalized at 1
% negatives = variable calculation of the negative terms of the summation
% estimation for cos (i.e. the even terms), initialized at 1

positives = 1;
negatives = 0;
i = 0;

if (nTerms > 2)
  for i = 2:2:nTerms
    positives = positives + (((x)^(2*i)) / (MyFactorial(2*i)));
  end
end

for i = 1:2:(nTerms-1)
    negatives = negatives - (((x)^(2*i)) / MyFactorial(2*i))
end

cosx = positives + negatives;

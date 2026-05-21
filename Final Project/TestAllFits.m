function [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg)
% This function tests all possible polyfits from polyorders 1-10
% and the power and exponential fits and then calls the function 
% BestRSq to find the best fit. Also calls the function StringBestFit 
% to output the string which labels the best fit for the data

% initializes the fit matrix to save the yFit, coeff, condNum, and
% rSq values for each fit, also initializes yFit, coeff, condNum,
% and rSq

  numSeasons = length(posAvg);
  numFits = 12;

  bestYFits = zeros(numFits, numSeasons);
  rSqVector = zeros(numFits, 1);

  bFI = 1;  % bestFitIterations
  
  
% loops through the polynomial orders 1-10 for MyPolyfit, saving
% each output to the bestFitMatrix

for m = 1:10
    [yFit,coeff,rSq] = MyPolyfit(time, posAvg, m);
    
    bestYFits(bFI, :) = yFit;
    rSqVector(bFI) = rSq;
    
    bFI = bFI + 1;
end


% calls the exponential fit
   [yFit, rSq, alphaExp, betaExp] = ExponentialFit(time, posAvg);
   
    bestYFits(bFI, :) = yFit;
    rSqVector(bFI) = rSq;
    
    bFI = bFI + 1;
    
% calls the power fit
   % creates a special time vector for the power fit because
   % the time vector starts at 0, and the natural log of 0 does
   % not exist, so the scale must change accordingly.
   
   timePow = time + 2000;
   
   [yFit,rSq, alphaPow, betaPow] = PowerFit(timePow, posAvg);
    
    bestYFits(bFI, :) = yFit;
    rSqVector(bFI) = rSq;
    

% finds the best rSq value
    [trueRSq, bestFitIndex] = BestRSq(rSqVector);
    
% pulls out the name of the best fit from the bestFitIndex value
% and the best fit
    trueFitName = StringBestFit(bestFitIndex);
    trueFit = bestYFits(bestFitIndex, :);
end

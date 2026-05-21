function bestFit = StringBestFit(bestFitIndex)
% This function takes the index of the lowest RSq value and then
% assigns the corresponding string labeling the polynomial order

% Key: 
   % 1-10 are the rSquared's of MyPolyFit for polyOrders 1-10.
   % 11 is the rSquared value for the power model fit
   % 12 is the rSquared value for the exponential model fit
   
if (bestFitIndex == 1) 
    bestFit = "Linear Fit";
    
elseif (bestFitIndex == 2)
    bestFit = "2nd Order Polynomial";
    
elseif (bestFitIndex == 3)
    bestFit = "3rd Order Polynomial";
    
elseif (bestFitIndex == 4)
    bestFit = "4th Order Polynomial";
    
elseif (bestFitIndex == 5)
    bestFit = "5th Order Polynomial";
    
elseif (bestFitIndex == 6)
    bestFit = "6th Order Polynomial";
    
elseif (bestFitIndex == 7)
    bestFit = "7th Order Polynomial";
    
elseif (bestFitIndex == 8)
    bestFit = "8th Order Polynomial";
    
elseif (bestFitIndex == 9)
    bestFit = "9th Order Polynomial";
    
elseif (bestFitIndex == 10)
    bestFit = "10th Order Polynomial";
    
elseif (bestFitIndex == 11)
    bestFit = "Power Model Fit";
    
elseif (bestFitIndex == 12)
    bestFit = "Exponential Model Fit";
end

end

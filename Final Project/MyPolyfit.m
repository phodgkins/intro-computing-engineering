function [yFit,coeff,rSq]=MyPolyfit(x,y,polyOrder)
  % This function creates a polynomial fit of the order polyOrder that is
  % fitted to the x and y vectors

  
  % check if the x and y vectors are the same length. If they're
  % not, set all results to not a number and return.
   if ((length(x) ~= length(y)) || (length(x) <= polyOrder)) 
     yFit = NaN;
     rSq = NaN;
     return;
   end
   
  % converts both x and y into column vectors
   x = x(:);
   y = y(:);
   
  % Set up the A vector   
   A = x.^(polyOrder:-1:0);
   
  % Calculate coefficient and yFit
   coeff = A\y;
   yFit = A*coeff;
   
 % Calculate R squared
  % Calculate the total sum of squares
    yAvg = mean(y);
    totalY = length(y);
    
    totalError(1:totalY) = y(1:totalY) - yAvg;
    
    SStot = sum(totalError.^2);
    
  % Calculate SSres
    totalResidual(1:totalY) = y(1:totalY) - yFit(1:totalY);
    
    SSres = sum(totalResidual.^2);
    
  % Calculate r^2
    rSq = 1 - (SSres / SStot);
 
end
   
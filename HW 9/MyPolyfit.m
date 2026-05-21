function [yFit,coeff,condNum,rSq]=MyPolyfit(x,y,polyOrder,isPlotted)
  % This function creates a polynomial fit of the order polyOrder that is
  % fitted to the x and y vectors
%% Code
  % Check if isPlotted was passed into the function
    passedValues = nargin;
     if (passedValues == 3)
       isPlotted = false;
     end
  
  % check if the x and y vectors are the same length
   if ((length(x) ~= length(y)) || length(x) <= polyOrder) 
     yFit = NaN;
     coeff = NaN;
     condNum = NaN;
     rSq = NaN;
     return;
   end
   
  % converts both x and y into column vectors
   x = x(:);
   y = y(:);
   
  % Set up the A vector   
   for a = 0:polyOrder
     A(:, a+1) = x.^(polyOrder - a);
   end 
   
  % Calculate coefficient
   coeff = A\y;
   
  % Calculate yFit
   for b = 1:(polyOrder + 1)
      newY(b, :) = coeff(b)*(x.^(polyOrder + 1 - b));
   end
   
   if (polyOrder > 0)
     yFit = sum(newY);
   else
     yFit = newY;
   end
   
 % Calculate R squared
  % Calculate the total sum of squares
    yAvg = sum(y) / length(y);
    SStot = sum((y-yAvg).^2);
  % Calculate SSres
    for n = 1:length(y)
       SSresVec(n) = y(n) - yFit(n);
    end
    SSres = sum(SSresVec);
  % Calculate r^2
    rSq = 1 - (SSres / SStot);
    
 % Get the condition number
  condNum = cond(A);
    
 % Plot the data if isPlotted is true
  if (isPlotted == true)
   hold on
     plot(x, yFit, 'b');
     plot(x, y, 'ro');
     title(sprintf('Poly Order %0.1f, R^2 = %0.4f', polyOrder, rSq))
     xlabel("Independant Variable")
     ylabel("Dependant Variable")
   hold off
  end
 
 return
   
 
%% Discuss
 % You need at least polyOrder+1 data points in x in order to ensure that
 % you have another coefficient for the constant term
function [yFit,coeff,rSq]=MyLinefit(x,y,isPlotted)

% Check if isPlotted was passed into the function
 passedValues = nargin;
 if (passedValues == 2)
     isPlotted = false;
 end
     

% Check that x and y are the same length
if (length(y) ~= length(x))
     yFit = NaN;
     coeff = NaN;
     rSq = NaN;
     return
end


% Check that x and y have at least two data points each
if (length(y) < 2 || length(x) < 2)
     yFit = NaN;
     coeff = NaN;
     rSq = NaN;
     return
end

% Make each vector a column vector
 x = x(:);
 y = y(:);
 
% Calculate the coefficients
 onesVec = ones(length(x), 1);
 A = [x, onesVec];
 coeff = A\y;
 
% Calculate yFit
 yFit = (coeff(1) * x) + (coeff(2) * onesVec);
  
% Calculate R squared
 rSq = CalcRsquared(y, yFit);
 
 % Plot the data if isPlotted is true
 if (isPlotted == true)
  hold on
     plot(x, yFit, 'b');
     plot(x, y, 'ro');
     title(sprintf('R^2 = %0.4f', rSq))
     xlabel("Independant Variable")
     ylabel("Dependant Variable")
  hold off
 end
 
 return

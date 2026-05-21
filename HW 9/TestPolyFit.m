function [yTest,yFit]=TestPolyFit
% This function tests the handmade MyLinefit against the Matlab polyfit
 
 % Set test vector x
  x = [1 3 4 7 8 9 10 12];
 % Set test vector y for a 4th order polynomial
  yTest = 3*(x.^4) + 2.3*(x.^3) + 2.7*(x.^2) + 5*x + 17;
  
 % Test MyPolyFit
  [yFit,coeff,condNum,rSq] = MyPolyfit(x, yTest, 4, false);
 
 % Generate the true coefficients and fit
   trueY = polyfit(x, yTest, 4);
   
 % Compare the true coefficients to the manual coefficients
  fprintf("Power\t True\t MyPolyfit\t polyfit\n");
  fprintf("4\t 3.0\t %0.4f\t \t%0.4f\n", coeff(1), trueY(1));
  fprintf("3\t 2.3\t %0.4f\t \t%0.4f\n", coeff(2), trueY(2));
  fprintf("2\t 2.7\t %0.4f\t \t%0.4f\n", coeff(3), trueY(3));
  fprintf("1\t 5.0\t %0.4f\t \t%0.4f\n", coeff(4), trueY(4));   
   
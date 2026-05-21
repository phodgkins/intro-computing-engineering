function [yTest,yFit,yFit1samp]=TestLinearFit

%% Testing with a valid vector set
% Set vector x
 x = [3 14 5 7];
 
% Set slope and intercept
 m = 0.75;
 b = -1.5;
 
% Solve for test vector
 yTest = (m*x) + b;
 
% Feed test data into MyLinefit
 yFit = MyLinefit(x, yTest, true);
 
% Print out the values
 fprintf("True slope: %0.3f \n True intercept: %0.3f \n", m, b);
 fprintf("Estimated slope : %0.3f \n Estimated intercept %0.3f \n", ...
        yFit(1), yFit(2));

  % Set vector x 
   x1 = [1,2];
   
  % Solve for test vector
   yTest = (m*x) + b;
  
   
  % Pass into MyLineFit
   yFit1samp = MyLinefit(x1, yTest)
   fprintf("The fit equation is %0.4f", yFit1samp);
   
% TabulateSquareRoots.m

%% Script
% computes the square root of 1,000,000 according to six levels of
% tolerance: 0.5, 0.1, 0.05, 0.01, 0.001, 0.0001

% also prints the outputs and their error tolerance in columns

a = 1000000;

% 0.5
   rt5 = ApproxSqrt(a, 0.5);
   
% 0.1
   rt1 = ApproxSqrt(a, 0.1);
   
% 0.05
   rt05 = ApproxSqrt(a, 0.05);
   
% 0.01
   rt01 = ApproxSqrt(a, 0.01);
   
% 0.001
   rt001 = ApproxSqrt(a, 0.001);
   
% 0.0001
   rt0001 = ApproxSqrt(a, 0.0001);
   
% prints values
  fprintf ("%0.4f %0.14f \n", 0.5, rt5)
  fprintf ("%0.4f %0.14f \n", 0.1, rt1)
  fprintf ("%0.4f %0.14f \n", 0.05, rt05)
  fprintf ("%0.4f %0.14f \n", 0.01, rt01)
  fprintf ("%0.4f %0.14f \n", 0.001, rt001)
  fprintf ("%0.4f %0.14f \n", 0.0001, rt0001)
  

  %% Discussion
  
  % Part A
    % The estimate does not drop smoothly when decreasing tol. The first
    % estimate is approximately 50x higher than the second estimate, and 
    % the difference between the second estimate and the fourth estimate is
    % appromimately 0.5537, a much smaller difference. This suggests that 
    % our model resembles an exponentially decreasing curve which plateaus 
    % at the actual value of the square root of a
  
  
  % Part B
    % The first equation to calculate error is particularly useful because
    % when basing the error, refinement is key. By keeping the difference
    % in absolute values, the error is only based on the difference in the
    % two guesses, and as such if our initial guess is lower than the new
    % guess, the error will still remain a positive number. Divinding by
    % the original guess, rather than the new guess, is useful because it
    % maintains the stability of the error rather than dividing by the new
    % number which might have overshot the actual value.
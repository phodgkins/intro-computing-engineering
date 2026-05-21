function [condNum, bCheck] = EquationPair1
% This function computes the solution to a pair of matrices that are built
% into the function, outputting a vector which checks how accurate the
% calculations are and the condition number of the solution

%% Matrix Solver Method

 % Setup Matrices
  A = [0.77, 1; 2.5, -1.7];
  b = [5.25; 2];

% Compute Solution
  solution = A\b;

 % Check Solution
  bCheck = A * solution;
 
 % Print Solution
  fprintf("X Coordinate: %0.3f \n Y Coordinate: %0.3f \n", solution(1), solution (2));

 % Compute the condition matrix 
  condNum = cond(A);
  
 % Print the condition number
  fprintf("Condition number = %0.3f \n", condNum)
%% Graphical Method

% Declare the symbolic variables
syms x

% Define the two reworked equations
   y1 = 5.25 - (0.77*x);
   y2 = ((2.5*x) - 2) / 1.7;

% Plot the two equations
 hold on
  xlabel("X")
  ylabel("Y")
  title("Y vs X Equation Pair 1")
  legend
 
 fplot(y1, [0 5])
 fplot(y2, [0 5])

 hold off
 % Estimated intersection: (2.8, 3)
 
end
 

function [condNum, bCheck] = EquationPair2
% This function computes the solution to a pair of matrices that are built
% into the function, outputting a vector which checks how accurate the
% calculations are and the condition number of the solution

%% Matrix Solver Method

 % Setup Matrices
  A = [0.5, -1; 1.02, -2];
  b = [-9.5; -18.8];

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
   y1 = (0.5*x) + 9.5;
   y2 = (.51*x) + 9.4;

% Plot the two equations
 hold on
  xlabel("X")
  ylabel("Y")
  title("Y vs X Equation Pair 2")
  legend
 
 fplot(y1, [7.5 12.5])
 fplot(y2, [7.5 12.5])

 hold off
 % Estimated intersection: (10, 14.5)
 
end
 
 %% Discussion
 % The condition number tells us the magnitude in the change in our outcome
 % if the input was changed slightly. As this pair of equations are almost
 % identical, any changes to the coefficients of the equations would result
 % in an increased degree of difference between the two equations, which
 % would drastically change the output. In contrast, the pair of equations
 % from the first problem are already so different that slight changes
 % wouldn't affect the solution as much as the second pairing.
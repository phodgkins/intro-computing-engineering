function x = ThreeByFour
% This function computes the solution to a pair of matrices that are built
% into the function, outputting the solutions vector

%% Code

% Sets up coefficients matrix
 A = [1, -2, 1; 2, -5, 3; 1, 2, 2; 2, 0, 3];
 b = [2; 6; 4; 5];
 
 % Calculate solutions
  x = A\b;
  
 % Check solutions 
  bCheck = A * x;

end
%% Discuss
% You can't determine the determinant of matrix A because you can only
% calculate a determinant if the matrix is a square; A is a 4x3 matrix

% The bCheck vector is close to the original b values; 6 is a constant
% between the two vectors, and the other three values are within 1/3 of the
% original value 

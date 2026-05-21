function [polyOut,areaIn,areaOut,detA] = PolygonWarper(polyIn,A)
% Inputs:
%   polyIn is an N x 2 matrix (N = # of vertices) for input polygon
%   A is an 2 x 2 matrix
% Outputs:
%   polyOut has the N x 2  warped polygon vertices
%   areaIn is the area of the input polygon
%   areaOut is the area of the warped polygon
%   detA is the determinant of A

detA = det(A);

areaIn = polyarea(polyIn(:,1),polyIn(:,2));

center = mean(polyIn);

polyOut = polyIn;

% Shift the center to (0,0)
 polyOut(:, 1) = polyOut(:, 1) - center(:, 1);
 polyOut(:, 2) = polyOut(:, 2) - center(:, 2);
 
% Warps polygon
 polyOut = polyOut * A;
 
% Shifts the center back
 polyOut(:, 1) = polyOut(:, 1) + center(:, 1);
 polyOut(:, 2) = polyOut(:, 2) + center(:, 2);
 
 areaOut = polyarea(polyOut(:, 1), polyOut(:, 2));
 
 
 
  
function dist = ComputeDistance(dMat, centerVec)
% function dist = ComputeDistance(dMat, centerVec)
% computes Euclidian distance from each data vector to the vector centerVec 
% Inputs:  
%   dMat is data matrix, size nFeat x nMeas 
%   centerVec a vector, size nFeat x 1
% Output:
%   dist is 1 x nMeas vector of Euclidian distances

[nFeat, nMeas] = size(dMat);
diffEq = zeros(nFeat, nMeas);
dist = zeros(1, nMeas);

diffEq(1:end) = dMat(:, 1:end) - centerVec;

dist(1:end) = sqrt(dot(diffEq, diffEq));

end





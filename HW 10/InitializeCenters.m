function centerVecs = InitializeCenters(dMat,nClus)
%function centerVecs = InitializeCenters(dMat,nClus)
% randomly picks nClus vectors out of dMat as starting guess for centerVecs
% Inputs:
%   dMat:  data matrix, size nFeat x nMeas
%   nClus:  number of clusters to form
% Outputs:  centerVecs, matrix of size nFeat x nClus

% HINT: look at randperm command

% Pulls out nFeat for indexing purposes
[nFeat, nMeas] = size(dMat);

% Pre-Allocates centerVecs
centerVecs = zeros(nFeat, nClus);
randomNum = randperm(nMeas, nClus);

% Fills centerVecs
    centerVecs = dMat(:, randomNum);

end


function centerVecs = UpdateClusterCenters(dMat,ixClus,nClus,isMedian)
% function centerVecs = UpdateClusterCenters(dMat,ixClus,nClus, isMedian)
% compute new cluster centers, based on most recent cluster assignments
% Inputs:
%   dMat:  data matrix, size nFeat x nMeas
%   ixClus:  vector of cluster # assigned to each example, length nMeas
%   nClus:  total number of clusters in problem
%   isMedian (optional logical variable, ignore for main solution)
% Output:
%   centerVecs: updated cluster center vectors, size nFeat x nClus

nFeat = size(dMat,1);
centerVecs = zeros(nFeat, nClus);

for n = 1:nClus
    dataVec = dMat(:, (ixClus == n));
    centerVecs(:, n) = mean(dataVec, 2);
end


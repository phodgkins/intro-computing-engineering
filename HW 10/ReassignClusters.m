function ixClusIDs = ReassignClusters(dist)
% function ixClusIDs = ReassignClusters(dist)
% assigns each cluster to the center it is closest to
% Input: 
%  dist: matrix of distances to cluster centers, size nClus x nMeas
% Output
%  ixClusIDs: vector of assigned cluster indices, length nMeas
%
% NOTE: this can be a one-line function


[~, ixClusIDs(1:(size(dist, 2)))] = min(dist(:, 1:size(dist, 2)));

end




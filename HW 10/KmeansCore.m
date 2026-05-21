function ClusInfo = KmeansCore(dMat,Par)
% function ClusInfo = KmeansCore(dMat,Par)
% main K-means (in extra credit, also K-medians!) clustering routine
% Inputs:
%   dMat:  data matrix, size nFeat x nSamp
%   Par: parameter structure, with fields:
%       Par.nClus:  number of clusters
%       Par.maxIter:  max iterations to run algorithm
%       Par.isMedian:  update method: mean or median
%
% Output:
%   ClusInfo:  output structure, with fields: 
%       ClusInfo.clusIds: vector of cluster assignments, length nSamp
%       ClusInfo.centerVecs: matrix of cluster center vectors, 
%           size nFeat x nClus
%       ClusInfo.sumDist:  summed total distance to assigned clusters,
%       length # iterations



% pick some initial random points
   centerVecs = InitializeCenters(dMat,Par.nClus);
% initialize loop variables
   [nMeas, nFeat] = size(dMat);
   counter = 0;
   isConverged = false;
   dist = zeros(Par.nClus, nFeat);
   ixClusIDs = zeros(Par.nClus, nFeat);
   sumDist = [];
% start while loop
   while (isConverged ~= true)
       
	% make a copy of our current best guess at cluster centers...
	centerVecsPrev = centerVecs;

	% calculate distance to each cluster center
    for n = 1:Par.nClus
	  dist(n, :) = ComputeDistance(dMat, centerVecs(:, n));
    end
	% reassign each vector to the nearest center
	  ixClusIDs = ReassignClusters(dist);
	% get summed distances across all clusters
	  sumDistScalar = GetSummedDistances(dist,ixClusIDs);
      sumDist = [sumDist, sumDistScalar];
	% update the cluster centers
      centerVecs = UpdateClusterCenters(dMat,ixClusIDs,Par.nClus,false);

	% check: are we done?
      counter = counter + 1;
	% call convergence check; pass in centerVecsPrev, other inputs
      isConverged = CheckConvergence(centerVecs,centerVecsPrev,...
                                     counter,Par.maxIter);
	
% end while loop
   end
% copy results to output structure

ClusInfo.clusIds = ixClusIDs;
ClusInfo.centerVecs = centerVecs;
ClusInfo.sumDist = sumDist;

end



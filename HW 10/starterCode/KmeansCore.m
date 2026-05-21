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

% initialize loop variables

% start while loop

	% make a copy of our current best guess at cluster centers...
	centerVecsPrev = FINISH ME;

	% calculate distance to each cluster center
	
	% reassign each vector to the nearest center
	
	% get summed distances across all clusters
	
	% update the cluster centers

	% check: are we done?

	% call convergence check; pass in centerVecsPrev, other inputs

	
% end while loop

% copy results to output structure


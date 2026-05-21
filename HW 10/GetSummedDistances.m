function sumDist = GetSummedDistances(dist,clusIds)
% function sumDist = GetSummedDistances(dist,clusIds)
% Sums up the distance from every data vector to its assigned cluster
% center.
% Inputs: 
%  dist is nClus x nMeas matrix of distances to cluster centers
%  clusIds is the cluster number assigned to each example (length nMeas)
% Output:
%  sumDist is a scalar (1x1) holding summed distances from each measurement
%  to its corresponding cluster center   

nMeas = size(dist, 2);

sumDist = 0;

for n = 1:nMeas
  distVec = dist(:, n);
  distMin = distVec(clusIds(n));
  sumDist = sumDist + distMin;
end

end

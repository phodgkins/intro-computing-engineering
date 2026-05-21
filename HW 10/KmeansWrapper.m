function [GoodClusInfo,BadClusInfo] = KmeansWrapper(dMat,Par,nRepeats)
% function [GoodClusInfo,BadClusInfo] = KmeansWrapper(dMat,Par,nRepeats)
% wrapper code to run KmeansCore repeatedly and find best and worst
% results, as measured by the final summed distance for each run
% Inputs:  
%   dMat, Par: same as KmeansCore (see help there)
%   nRepeats:  number of times to repeat kmeans 
% Outputs:
%   GoodClusInfo:  output of KmeansCore that has the minimum 
%      summed distance between each vector and its assigned center
%   BadClusInfo:  output of KmeansCore that has the maximum 
%      summed distance between each vector and its assigned center

% HINT:  remember 'min' and 'max' have multiple outputs

% loop nRepeats times, call KmeansCore, store results in cell array,
% and build up vector holding last value in sumDist vector each time
nFeats = size(dMat, 1);
for m = 1:nRepeats
    Clus = KmeansCore(dMat, Par);
    
    output(m).clusIds = Clus.clusIds;
    output(m).centerVecs = Clus.centerVecs;
    output(m).sumDist = Clus.sumDist;
    
end

bestK = 100000000;
bestKIndex = 0;
worstK = 0;
worstKIndex = 0;
% find best k-means output, copy result to output
for m = 1:nRepeats
    for b = 1:nFeats
    if (output(m).sumDist(b) <= bestK)
        bestK = output(m).sumDist(b);
        bestKIndex = m;
    end
 % find worst k-means output, copy result to output

    if (output(m).sumDist(b) >= worstK)
        worstK = output(m).sumDist(b);
        worstKIndex = m;
    end
    end
end

GoodClusInfo = output(bestKIndex);
BadClusInfo = output(worstKIndex);

end
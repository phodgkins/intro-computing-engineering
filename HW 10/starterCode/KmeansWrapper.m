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


% find best k-means output, copy result to output

% find worst k-means output, copy result to output

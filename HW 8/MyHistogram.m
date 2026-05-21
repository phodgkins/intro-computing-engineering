function [xCen,n] = MyHistogram(dataVec,nBins)
% Creates a homemade histogram using matlab graphing tools

% Pre-allocate xCen and n
 xCen = zeros(1, nBins);
 n = zeros(1, nBins);

% Determining bin width
 maxBin = max(dataVec);
 minBin = min(dataVec);
 rangeValues = maxBin - minBin;
 widthBins = rangeValues / nBins;
 
 % Loop over the bin width
  for i = 1:nBins
    % Calculate bin edges
      lowerEdge = minBin + ((i-1) * widthBins);
      upperEdge = minBin + (i * widthBins);
    % Calculate average bound and stores it
      averageBound = (lowerEdge + upperEdge) / 2;
      xCen(i) = averageBound;
    % Stores values that fall in the bin
      if (i < nBins)
        valuesInBin = dataVec(dataVec >= lowerEdge & dataVec < upperEdge);
        n(i) = length(valuesInBin);
      else
        valuesInBin = dataVec(dataVec >= lowerEdge & dataVec <= upperEdge);
        n(i) = length(valuesInBin);
      end
  end
      
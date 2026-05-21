function rSquared = CalcRsquared(y,yfit)

% Check y and yfit are the same length
 if (length(y) ~= length(yfit))
     rSquared = NaN;
     return
 end

% Check dimensions of input vector
 sizeY = size(y);
 sizeYFit = size(yfit);
 
if (sizeY == sizeYFit)
 % Compute SStot
  yAvg = sum(y) / length(y);
  totDiff = (y - yAvg).^2;
  SStot = sum(totDiff);
 
 % Compute SSres
  resDiff = (y - yfit).^2;
  SSres = sum(resDiff);
else
 yfit = transpose(yfit);
 
 % Compute SStot
  yAvg = sum(y) / length(y);
  totDiff = (y - yAvg).^2;
  SStot = sum(totDiff);
 
 % Compute SSres
  resDiff = (y - yfit).^2;
  SSres = sum(resDiff);
end

% Compute R Squared
 rSquared = 1 - (SSres / SStot);
 
return


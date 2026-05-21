function outStr = CalcStats(instBPM)
% function outStr = CalcStats(instBPM)
% computes statistics (mean, median, std dev)
% and defines output string

% Pippa Hodgkins

x = mean(instBPM);
y = median(instBPM);
z = std(instBPM);

outStr = sprintf('Heartrate, BPM: mean %0.0f, median %0.0f, stdev %0.1f', ...
    x, y, z);


return


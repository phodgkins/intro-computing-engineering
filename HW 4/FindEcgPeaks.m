function iPeaks  = FindEcgPeaks(ecg,threshold)
% function iPeaks  = FindEcgPeaks(ecg,threshold);
% find samples in input vector 'ecg' that are
% peaks, and are above the value 'threshold'

% Pippa Hodgkins

iPeaks = [];
location = [];
ep = length(ecg);

for p = 2:(length(ecg)-1)
    if (ecg(p) > ecg(p-1)) && (ecg(p) > ecg(p+1)) && (ecg(p) > threshold)
        location(p) = p;
    end
end

if (ecg(1) > ecg(2)) && (ecg(1) > threshold)
    location(1) = 1;
end

if (ecg(ep)) > ecg(ep - 1) && (ecg(ep) > threshold)
    location(ep) = ep;
end

logic = location > 0;
iPeaks = location(logic);

return
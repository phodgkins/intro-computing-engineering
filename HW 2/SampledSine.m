function [y, t] = SampledSine(amp, freq , dT, numSamples)

% Checks that dT and numSamples are positive
if (dT < 0) 
    y = [];
    return
end

if (numSamples < 0)
    y = [];
    return
end

% Defines vector t (time)
t = [0:dT:numSamples-1];

% Defines vector y 
y = amp * sin(2*pi*freq.*t)




% Defines the variables dT, amp, and numSamples for use in the SampledSine
% function call

amp = 10;

dT = 0.1;

numSamples = 6;

t = [0:dT:numSamples-1];

% Calls SampledSine for f = 0.2 Hz, f = 1.0 Hz, f = 2.5 Hz, and f = 4.5 Hz

y1 = SampledSine(amp, 0.2, dT, numSamples);

y2 = SampledSine(amp, 1.0, dT, numSamples);

y3 = SampledSine(amp, 2.5, dT, numSamples);

y4 = SampledSine(amp, 4.5, dT, numSamples);

% Creates Plots for f = 0.2 Hz

plot(t, y1, 'o--')

xlabel('Time, sec')
ylabel('Signal')
title('f = 0.2 Hz')

subplot (2, 2, 1)

% Creates plot for f = 1.0 Hz

plot(t, y2, 'o--')

xlabel('Time, sec')
ylabel('Signal')
title('f = 1.0 Hz')

subplot (2, 2, 2)

% Creates plot for f = 2.5 Hz

plot(t, y3, 'o--')

xlabel('Time, sec')
ylabel('Signal')
title('f = 2.5 Hz')

subplot (2, 2, 3)

% Creates plot for f = 4.5 Hz

plot(t, y4, 'o--')

xlabel('Time, sec')
ylabel('Signal')
title('f = 4.5 Hz')

subplot (2, 2, 4)

% As the frequency increases, the period of the sinwave decreases, as the
% period is just equal to the inverse of the frequency. As the period
% measures the distance length of one full sin wave, the increase
% in frequency leads to an increase in sin waves during the given time
% period. For example, the period of the 0.2 Hz graph is 5, so there is
% only one sin wave in the graph. For the 2.5 Hz frequency, the period
% is 0.4. 

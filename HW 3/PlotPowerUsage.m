% PlotPowerUsage.m
% Plots the linear interpolation of time vs power and the original values

load powerDataset.mat

timeMinutes = [timeMinutes]';
powerWatts = [powerWatts]';

time = [15:15:180];

powerInterp = zeros(1, 12);

i = 0;

for i = 1:(length(time))
    powerInterp(i) = LinearInterp(time(i), timeMinutes, powerWatts);
end

plot(timeMinutes, powerWatts, 'bx')

hold on

plot(time, powerInterp, 'ro:')






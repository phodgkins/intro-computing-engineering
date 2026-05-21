% FindThermocline.m
% Calculates the thermocline of the data

load thermoclineData.mat

deriv = GradientUneven(tempCelcius, depthMeters);

minimum = deriv==min(deriv);

minDerivTemp = tempCelcius(minimum);
minDerivDepth = depthMeters(minimum);

hold on

plot(tempCelcius, depthMeters)

plot(minDerivTemp, minDerivDepth, 'ro')

axis ij

xlabel("Temperature (C)")
ylabel("Depth (m)")

title(sprintf("Thermocline Depth: %0.1f meters", minDerivDepth))

hold off


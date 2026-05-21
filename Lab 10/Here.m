wload CO2_nohdr.csv

data = CO2_nohdr;
% read in data here!! 

% pull out the data
t = data(:,4);  % time in years
smoothedTrend = data(:,8);
rawData = data(:,9);

%% find the first derivative from the smoothed data
dt = mean(diff(t)); 
deriv = gradient(smoothedTrend)/dt;  % 1st deriv, centered

figure,
subplot(211)
plot(t,rawData,'.',t,smoothedTrend)
grid on
ylabel('CO_2 PPM')
subplot(212)
plot(t,deriv,'Linewidth',2)
grid on
xlabel('Time, years')
ylabel('Estimated derivative, PPM/year')

%%
% Setup matrix A
A(:,1) = t.^4;
A(:, 2) = t.^3;
A(:, 3) = t.^2;
A(:, 4) = t;
A(:, 5) = ones(1, length(t));

p = A\rawData;

y = zeros(length(t), 1);
y = (p(1)*(t.^4)) + (p(2)*(t.^3)) + (p(3)*(t.^2)) + (p(4)*t);

figure(1)
hold on
scatter(t,rawData)
plot(t, y)
title("Handmade")
hold off

%% Using polyfit
polyFitted = polyfit(t, rawData, 4);
y2 = polyval(polyFitted, t);

figure(2)
hold on
scatter(t, rawData)
plot(t, y)
plot(t, y2)
title("Handmade vs polyfit")
hold off

%% Step 3
A2 = cond(A);
tShifted = t - 1950;

A(:,1) = tShifted.^4;
A(:, 2) = tShifted.^3;
A(:, 3) = tShifted.^2;
A(:, 4) = tShifted;
A(:, 5) = ones(1, length(t));

p = A\rawData;

y = (p(1)*(tShifted.^4)) + (p(2)*(tShifted.^3)) + (p(3)*(tShifted.^2)) + (p(4)*tShifted) + p(5);

polyFitted = polyfit(tShifted, rawData, 4);
y2 = polyval(polyFitted, tShifted);

figure(3)
hold on
scatter(tShifted,rawData)
plot(tShifted, y)
plot(tShifted, y2)
title("Handmade, shifted")
hold off

%% Step 4
newDeriv = (p(1)*4*(tShifted.^3)) + (p(2)*3*(tShifted.^2)) + (p(3)*2*(tShifted)) + p(4);

figure(4)
hold on
plot(t, newDeriv)
plot(t, deriv)
hold off

%% Stretch Goal

A(:,1) = tShifted.^4;
A(:, 2) = tShifted.^3;
A(:, 3) = tShifted.^2;
A(:, 4) = tShifted;
A(:, 5) = ones(1,length(t));
A(:, 6) = sin(2*pi*tShifted);
A(:, 7) = cos(2*pi*tShifted);

p = A\rawData;

y = (p(1)*(tShifted.^4)) + (p(2)*(tShifted.^3)) + (p(3)*(tShifted.^2)) + ...
    (p(4)*tShifted) + p(5) + (p(6)*sin(2*pi*tShifted)) + (p(7)*cos(2*pi*tShifted));

figure(5)
hold on
scatter(tShifted, rawData)
plot(tShifted, y)
title("Fancy Fits")
hold off

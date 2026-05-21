
data = csvread('CO2_nohdr.csv');

% pull out the data
t = data(:,4);  % time in years
smoothedTrend = data(:,8);
rawData = data(:,9);

% find the first derivative from the smoothed data
%  dt is difference between adjacent time steps; 
%  it varies slightly, so average all the values
dt = mean(diff(t)); 

% 1st deriv, centered
numericalDeriv = gradient(smoothedTrend)/dt;  

% * copy this file to co2Fits.m for problem 3 *
% --- no need to modify code above ----

figure,
subplot(211)
plot(t,rawData,'.',t,smoothedTrend)
grid on
ylabel('CO_2 PPM')
subplot(212)
plot(t,numericalDeriv,'Linewidth',2)
grid on
xlabel('Time, years')
ylabel('Estimated derivative, PPM/year')



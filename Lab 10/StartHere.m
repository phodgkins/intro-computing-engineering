load CO2_nohdr.csv

data = CO2_nohdr;
% read in data here!! 

% pull out the data
t = data(:,4);  % time in years
smoothedTrend = data(:,8);
rawData = data(:,9);

% find the first derivative from the smoothed data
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


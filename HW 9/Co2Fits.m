% Co2fits.m 

%% Given Code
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

%% Part A
 % Fit a 3rd and 4th order polynomial to rawData
  [tOrder, coeff3, cond3, rSq3] = MyPolyfit(t, rawData, 3);
  [fOrder, coeff4, cond4, rSq4] = MyPolyfit(t, rawData, 4);
  
 % Create the tShifted vector
  avgTime = mean(t);
  tShifted = t - avgTime;
  
 % Fit a 3rd and 4th order polynomial to rawData with tShifted
  [tOrderS, coeff3s, cond3s, rSq3s] = MyPolyfit(tShifted, rawData, 3);
  [fOrderS, coeff4s, cond4s, rSq4s] = MyPolyfit(tShifted, rawData, 4);
  
 % Plot the 4th order fit and rawData
  hold on
   plot(tShifted, rawData, "ro")
   plot(tShifted, fOrderS)
   title("Raw Data vs 4th order polynomial")
   xlabel("Years")
   ylabel("CO_2, ppm")
  hold off 
  
 % Create table comparing the four different fits
  % Table Header
   fprintf("PolyOrder\t Centered\t R^2\t Condition #\n")
  % Data
   fprintf("3\t \tno\t \t%0.4g\t %0.4g\n", rSq3, cond3)
   fprintf("4\t \tno\t \t%0.4g\t %0.4g\n", rSq4, cond4)
   fprintf("3\t \tyes\t \t%0.4g\t %0.4g\n", rSq3s, cond3s)
   fprintf("4\t \tyes\t \t%0.4g\t %0.4g\n", rSq4s, cond4s)
   
  % Display the 4 different estimated polynomial coefficients
   fprintf("\nThird Order non-Shifted coefficient: %0.4f %0.4f %0.4f %0.4f\n", ...
           coeff3(1),coeff3(2),coeff3(3),coeff3(4))
   fprintf("Fourth Order non-Shifted coefficient: %0.4f %0.4f %0.4f %0.4f %0.4f\n", ...
           coeff4(1),coeff4(2),coeff4(3),coeff4(4), coeff4(5))
   fprintf("Third Order Shifted coefficient: %0.4f %0.4f %0.4f %0.4f\n", ...
           coeff3s(1),coeff3s(2),coeff3s(3),coeff3s(4))
   fprintf("Fourth Order Shifted coefficient: : %0.4f %0.4f %0.4f %0.4f %0.4f\n", ...
           coeff4s(1),coeff4s(2),coeff4s(3),coeff4s(4), coeff4s(5))
   
 %% Part B
  % Shifted Prediction date
   shift = 2018 - avgTime;
   prediction = (coeff4s(1)*shift^4) + (coeff4s(2)*shift^3) + ...
                (coeff4s(3)*shift^2) + (coeff4s(4)*shift) + coeff4s(5);
            
   fprintf("Predicted CO2 level: %0.4f ppm\n", prediction);
   
 %% Part C
  [tenOrderS, coeff10s, cond10s, rSq10s] = MyPolyfit(tShifted, rawData, 10);
   hold on
   plot(tShifted, rawData, "ro")
   plot(tShifted, tenOrderS)
   title("Raw Data vs 10th order polynomial")
   xlabel("Years")
   ylabel("CO_2, ppm")
  hold off 
  
 %% Part D 
  estimatedDeriv4 = (4*coeff4(1)*t.^3) + (3*coeff4(2)*t.^2) + ...
                   (2*coeff4(3)*t) + coeff4(4);
  estimatedDeriv4s = (4*coeff4s(1)*tShifted.^3) + ...
                   (3*coeff4s(2)*tShifted.^2) + ...
                   (2*coeff4s(3)*tShifted) + coeff4s(4);
  hold on
  plot(t, numericalDeriv)
  plot(t, estimatedDeriv4)
  plot(t, estimatedDeriv4s)
  hold off
  
%% Part E - PolyPlusSinefit
  fancyFit = MyPolyPlusSinefit(tShifted, rawData, 4, 1);
  
%% Discuss
 % You could use R^2 to determine the maximum polynomial that would work
 % as a fit for the data. As well, you could use the condition number to 
 % determine whether or not the polynomial order is too high to give an
 % accurate fit for the data.
 
 % The shape of the centered calculated derivative is more rounded in line
 % with the data
 
 % The shape of the two fits differ because the shifted fit uses smaller
 % spaces between data points, which allows for a more accurate graident 
 % shape if the spaces between the data points are smaller
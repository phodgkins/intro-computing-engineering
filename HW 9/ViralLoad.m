function [alpha,beta]=ViralLoad
 % This function fits an exponential model to the data
 
%% Code
 % Sets up data vectors
  timeData = [0, 2, 4, 6, 8, 10];
  viralLoad = [33550, 12170, 975, 150, 88, 55];
  
 % Converts data
  logLoad = log(viralLoad);
  
 % Plots polyfit
  subplot(2,1,1)
  [lineFit, coeff, cond, rSq] = MyPolyfit(timeData, logLoad, 1, true);
  title("PolyFit of Viral Load and Treatment Duration")
  xlabel("Treatment Duration")
  ylabel("Viral Load")
  
 % Calculate alpha and beta
  alpha = exp(coeff(2));
  beta = coeff(1);
  
% Plots exponential model
 subplot(2,1,2)
 semilogy(timeData, viralLoad)
 hold on
 plot(timeData, viralLoad, 'ro')
 title("Exponential fit for Viral Load and Treatment Duration")
 xlabel("Treatment Duration")
 ylabel("Viral Load")
 hold off
 
% Predicts for weeks 0-20
 newTime = [0:20];
 predictedLoad = alpha * exp(beta*newTime);

%% Discuss
 % We used a loglog plot for Viscosity curve because the loglog plot
 % pulls the exponent alpha down to be converted into a linear fit for 
 % plotting, in line with the equation for Viscosity curve, whereas we 
 % used a semilogy plot for Viral Load because a semilogy plot pulls the
 % x and alpha exponent down in order to plot it on a linear plot
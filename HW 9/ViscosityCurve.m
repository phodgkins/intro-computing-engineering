function [alpha,beta]=ViscosityCurve
 % This function fits a power law to the data
 
% Inputs Viscosity Data
 viscosityData = [1.35, 0.085, 0.012, 0.012];
 tempData = [26.67, 93.33, 148.89, 315.56];
 
% Convert Viscosity Data
 logVis = log10(viscosityData);
 logTemp = log10(tempData);
 
% Does Polyfit and plots it
 subplot(2,1,1)
 [fit, coeff, cond, rSq] = MyPolyfit(logTemp, logVis, 1, true);
 title("Fitted Viscosity and Temperature")
 xlabel("Temperature")
 ylabel("Viscosity")

% Calculates alpha and beta
 alpha = 10^coeff(2);
 beta = coeff(1);
 
% Does the power fit
 subplot(2,1,2)
 loglog(tempData,viscosityData);
 hold on
 plot(tempData, viscosityData, 'ro')
 title("Loglog of Temperature and Viscosity")
 xlabel("Temperature")
 ylabel("Viscosity")
 hold off
 
% Predict the viscosity of the new temperature vector
  newTemp = linspace(10, 400, 51);
  predictedV = alpha * newTemp.^beta;
  
 
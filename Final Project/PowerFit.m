function [yfit,rSq,alpha,beta]=PowerFit(x,y)
 % This function fits a power law to the data
 
% Convert Viscosity Data
 logY = log10(y);
 logX = log10(x);
 
% Does Polyfit and plots it
 [yfit, coeff, rSq] = MyPolyfit(logY, logX, 1);
 
% Calculates alpha and beta
 alpha = 10^coeff(2);
 beta = coeff(1);
  
end
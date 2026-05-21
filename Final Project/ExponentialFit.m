function [lineFit,rSq,alpha,beta]= ExponentialFit(x,y)
 % This function fits an exponential model to the data
  
 % Converts data
  logY = log(y);
  
 % Plots polyfit
  [lineFit, coeff, rSq] = MyPolyfit(x, logY, 1);
  
 % Calculate alpha and beta
  alpha = exp(coeff(2));
  beta = coeff(1);
  
end

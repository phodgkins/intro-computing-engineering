function HRButtonPushed(app, event, totHR)
% This function takes the matrix of the total home runs and plots 
% the average home runs per season and the best fit line that
% TestAllFits computes

% Set up the total home runs matrix and the time vector

  totHR(1, :) = [];
  time = (0:18);
  
% Calculates the average number of home runs per season and the 
% best fit line and associated RSquared  

  posHR = FindAvg(totHR);
  [trueRSq, trueFitName, trueFit] = TestAllFits(time, posHR);
  
% Plots the data and the best fit

  cla(app.UIAxes);  
  hold(app.UIAxes,'on');
  plot(app.UIAxes, time, posHR, 'ko');
  plot(app.UIAxes, time, trueFit, 'r');
  hold(app.UIAxes,'off');
  
% Puts out the best fit line label and the calculated RSquared   
  app.BestFitLineEditField.Value = trueFitName;
  app.r2EditField.Value = trueRSq;
end
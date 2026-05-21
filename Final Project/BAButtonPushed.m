function BAButtonPushed(app, event, totBatAvg)
% This function takes the matrix of the total batting averages
% and plots the averages per season and the best fit line that
% TestAllFits computes

% Set up the total batting averages matrix and the time vector
  
  totBatAvg(1, :) = [];
  time = (0:18);
  
% Calculates the average batting average per season and the 
% best fit line and associated RSquared

  posAvg = FindAvg(totBatAvg);
  [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
  
% Plots the data and the best fit

  cla(app.UIAxes);
  hold(app.UIAxes,'on');
  plot(app.UIAxes, time, posAvg, 'bo');
  plot(app.UIAxes, time, trueFit, 'g');
  hold(app.UIAxes,'off');
  
% Puts out the best fit line label and the calculated RSquared  
  
  app.BestFitLineEditField.Value = trueFitName;
  app.r2EditField.Value = trueRSq;
  
end

% BBallStats.mat

%% Code - Scoring Data
% load in the data
 load basketballData.mat
 
% Uses the MyHistogram function to create a homemade histogram for field
% goal percentage using 20 bins
 figure(1)
 subplot(2,2,1)
 
 [x, y] = MyHistogram(FieldGoalPercentage, 20);
 bar(x,y)
 
 title("MyHistogram Field Goal %");
 ylabel("Frequency");
 xlabel("Field Goal %");
 
% Uses qqplot to make a quantile plot for field goal %
 subplot(2,2,2)
 
 qqplot(FieldGoalPercentage)
 title("QQPlot Field Goal %")
 
% Uses the MyHistogram function to create a homemade histogram for the
% average points per game
 subplot(2,2,3)
 
  [x, y] = MyHistogram(AveragePointsPerGame, 20);
  bar(x,y)
  
  title("MyHistogram Average Points Per Game")
  ylabel("Frequency")
  xlabel("Average Points Per Game")
  
% Uses qqplot to make a quantile plot for average points per game
 subplot(2,2,4)
 
 qqplot(AveragePointsPerGame)
 title("QQPlot Average Points Per Game")
 
 %% Code - Scoring vs Height Groups
 figure(2)
 extraTall = HeightFeet >= 6.5;
 
 boxplot(AveragePointsPerGame, extraTall, 'Labels', {'< 6.5', '6.5+'});
 title("Scoring as a Function of Height")
 ylabel("Average Points")
 %% Dicuss - Scoring Data
 % The field goal percentage appears to be mostly normally distributed
 % based on the qqplot, as most of the data points follow the line which
 % marks the normally distributed model population. The average points per
 % game is not as normally distributed as the field goal percentage, as the
 % final third of the data veers off the line that marks the normally
 % distributed data.
 
 %% Discuss - Scoring vs Height Groups
 % The groups do not appear to score differently. The average points per
 % game for the two groups are close, although the scoring for the shorter
 % players appears to have a smaller range compared to the taller players.
% BasketballCorrelations.m

%% Code
% loads basketball data
 load basketballData.mat
 
% plots height vs weight
 subplot(2, 3, 1)
 
 hold on
 scatter(HeightFeet, WeightLbs)
 
 MyLinefit(HeightFeet, WeightLbs, true);
 
 xlabel("Height (ft)")
 ylabel("Weight (lbs)")
 
 hold off

% plots height vs field goal percentages
 subplot(2, 3, 2)
 
 hold on
 
 MyLinefit(HeightFeet, FieldGoalPercentage, true);
 xlabel("Height (ft)")
 ylabel("Field Goal %")
 
 hold off
 
% plots height vs free throw %
 subplot(2, 3, 3)
 
 hold on
 
 MyLinefit(HeightFeet, FreeThrowPercentage, true);
 xlabel("Height (ft)")
 ylabel("Free Throw%")
 
 hold off

% plots weight vs field goal %
 subplot(2, 3, 4)
 
 hold on
 
 MyLinefit(WeightLbs, FieldGoalPercentage, true);
 xlabel("Weight (lbs)")
 ylabel("Field Goal %")
 
 hold off
 
% plots free throw % vs average points per game
 subplot(2, 3, 5)
 
 hold on
 
 MyLinefit(FreeThrowPercentage, AveragePointsPerGame, true);
 xlabel("Free Throw %")
 ylabel("Avg pts per game")
 
 hold off
 
% plots field goal % vs average points per game
 subplot(2, 3, 6)
 
 hold on
 
 MyLinefit(FieldGoalPercentage, AveragePointsPerGame, true);
 xlabel("Field Goal %")
 ylabel("Avg pts per game")
 
 hold off
 
 %% Discuss
 % 1) The r^2 value of 0.6961 suggests that the linear fit is a decent fit
 % for the data set. There appears to be one noticable outlier at
 % approximately 6 feet, where the player's weight is significantly lower
 % than the average weight. However, it doesn't appear to have
 % significantly affected line fit
 
 % 2) The data does vaguely support the idea that it is beneficial to be a
 % tall basketball player. The r^2 value of 0.24 suggests that there is
 % some correlation between being tall and having a heigher field goal
 % percentage, but the correlation is not strong. There are two significant
 % outliers at around 5.9 ft and 7.4 feet which do affect the linear fit
 
 % 3) It is surprising that the r^2 value is so low, as I expected the
 % taller basketball players to generally have slightly higher free throw
 % percentage. The extremely low r^2 of 0.0672 suggests that there is
 % almost no correlation between the two variables. There are two
 % significant ouliers that may be pulling the linear fit towards the
 % negative slope. 
 
 % 4) I believe the results here, because the weight is strongly correlated
 % with height, and height is strongly correlated with field goal
 % percentage, so it makes sense that weight would correlate with field
 % goal percentage. The r^2 value of 0.2663 suggests a weak correlation
 % between the two variables. There is one significant outlier at
 % approximately 152 lbs that seems to be affecting the linear fit
 
 % 5) It appears that the field goal percentage vs average points per game
 % is more important, as there is a stronger correlation between having a
 % higher field goal percentage and having a higher average points per game
 % compared to the correlation of free throw percentage and average
 % points per game. However, neither correlation is particularly strong, as
 % both r^2 values are less than 0.1200. For the free throw plot, there is
 % one strong outlier at 0.22% that is definately affecting the linear fit.
 % There is also a strong outlier at approximately 0.43% that is affecting
 % the linear fit.
function posAvg = FindAvg(totBatAvg)
% This function finds the average batting statistic per season 
% given the matrix result of the position's csv file and then 
% returns a vector of the averages

%% A note on finding the average batting average per season
% Because the number of qualified players at each position changes
% per season, the csv file substitues zeros where there are 
% fewer that the maximum number of players at that position, so
% using the built in mean function in matlab would produce 
% inaccurate results. 

%% Code

% pre-allocation of the posAvg vector and the summation value
   [y, x] = size(totBatAvg);
   
   posAvg = zeros(1, x);
   
% sets up the for loop to cycle through each season, resetting
% the sum of the batting averages and the number of batters
% each time and

   for n = 1:x
       battingSum = 0;
       numBatters = 0;
       
       for m = 1:y
           if (totBatAvg(m,n) ~= 0)
               battingSum = battingSum + totBatAvg(m,n);
               numBatters = numBatters + 1;
           end
       end
       
       posAvg(n) = battingSum / numBatters;
   end
   
% flip the posAvg vector so that posAvg(0) has the average 
% batting average for the 2000 season
  
   posAvg = flip(posAvg);
end

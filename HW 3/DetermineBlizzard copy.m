function [isBlizzard, blizzardDuration] = DetermineBlizzard(visibilityMiles, ...
    windSpeedMph)
% function determines 
% a) whether during a 24 hour data collection period there were conditions 
%    that would qualify as a blizzard
% b) how long those conditions lasted
% If there was more than one blizzard, the function should identify the
% maximum duration of blizzard conditions during the 24 hour period

% The variables maxHours and hoursRow are counting variables; they are
% updated whenever there are blizzard conditions
blizzardDuration = 0;
hoursRow = 0;

% The vector blizzard is a vector of 0s and 1s that is 24 spaces long. If
% there is a blizzard during the 24 hour time period, the hour
% corresponding to the space in the blizzard vector will be updated to 1
blizzard = zeros(1,length(visibilityMiles));

% The vector hoursInRow is similar to blizzard, in that it is updated every
% time there are blizzard conditions with the number of hours in a row the
% blizzard has been occuring
hoursInRow = zeros(1,length(visibilityMiles));

for b = 1:length(visibilityMiles)
    % this conditional determines if there was a blizzard during the hour
    % slot in the vectors visibilityMiles and windSpeedMph and updates the
    % blizzard vector accordingly
    if (visibilityMiles(b) <= 0.5) && (windSpeedMph(b) >= 30)
        blizzard(b) = 1;
    end
    
    % this conditional updates the hoursRow variable if there was a
    % blizzard; if there was not a blizzard during the hour slot the
    % hoursRow vector is reset to 0
    if blizzard(b) == 0
        hoursRow = 0;
    elseif blizzard(b) == 1
        hoursRow = hoursRow + 1;
    end
    
    % this stores the value of hoursRow in hoursInRow, tracking how many
    % hours (if any) the blizzard has been ongoing
    hoursInRow(b) = hoursRow;
    
    if hoursInRow(b) > blizzardDuration
        blizzardDuration = hoursInRow(b)
    end
end
    
logicalBlizzard = (blizzard > 0);
trueBlizzard = blizzard(logicalBlizzard);

if length(trueBlizzard) >= 1
    isBlizzard = true
else
    isBlizzard = false
end
    
end


    

        
        
        
        
    

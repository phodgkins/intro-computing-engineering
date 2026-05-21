function stormType = ClassifyStorm(windSpeedMph)

if (windSpeedMph >= 73.5)
    stormType = 'hurricane';
elseif (windSpeedMph >= 38.5)
    stormType = 'tropical storm';
else 
    stormType = 'tropical depression';
end
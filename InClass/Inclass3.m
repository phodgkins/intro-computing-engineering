fid = fopen('bostonWeather.csv', 'r')

line1 = fgetl(fid);
line2 = fgetl(fid);

fprintf("%s\n", line1)
fprintf("%s\n", line2)

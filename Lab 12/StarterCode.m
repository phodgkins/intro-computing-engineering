
% open the "serial port" (actually, a text file)
% WHEN CONNECTED TO ARDUINO, THIS SHOULD JUST BE DONE ONCE AT START OF
% SESSION
obj = OpenSerialPort_dummy('starter');

% write a few commands to 'obj'
fwrite(obj,'i','char'); % 'i' =  initialize
fwrite(obj,'d','char'); % 'f' = move forward a row & take data
fwrite(obj,'u','char'); % 'b' means back up a row
fwrite(obj,'q','char'); % 'b' means back up a row

% close the "serial port" (actually, a text file)
% WHEN CONNECTED TO ARDUINO, THIS SHOULD JUST BE DONE ONCE AT END OF
% SESSION
fclose(obj);  
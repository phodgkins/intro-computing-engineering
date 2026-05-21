% MoveScanner.m

%obj = OpenSerialPort('starter');

fwrite(obj,'i','char'); % 'i' =  initialize

k = 1;

while k < 6
  fwrite(obj, 'u', 'char');
  pause(1.5);
  k = k + 1;
end

k = 1;

while k < 6
  fwrite(obj, 'd', 'char');
  pause(1.5);
  k = k + 1;
end

k = 1;

while k < 6
  fwrite(obj, 'l', 'char');
  pause(1.5);
  k = k + 1;
end

k = 1;

while k < 6
  fwrite(obj, 'r', 'char');
  pause(1.5);
  k = k + 1;
end

fwrite(obj, 'q', 'char');

%fclose(obj); 
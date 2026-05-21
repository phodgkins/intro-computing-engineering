% ScanAndStore.m

obj = OpenSerialPort_dummy('starter');

fwrite(obj,'i','char'); % 'i' =  initialize

nRows = 3;
nColumns = 4;

for m = 1:nColumns
  for k = 1:nRows
    fwrite(obj,'d','char'); % 'f' = move forward a row & take data
    fwrite(obj, 's', 'char');
    f = ReadFromSerial_dummy;
    f = str2double(f);
    H(k, m) = f;
  end
  for w = 1:nRows
        fwrite(obj,'u','char');
  end
    fwrite(obj,'l','char');
end

for n = 1:nColumns
fwrite(obj,'r','char');
end

fwrite(obj, 'q', 'char');

fclose(obj);  
% ScanAndStore.m

obj = OpenSerialPort('/dev/tty.usbmodem14101');

fwrite(obj,'i','char'); % 'i' =  initialize

nRows = 30;
nColumns = 15;

for m = 1:nColumns
  for k = 1:nRows
    fwrite(obj,'d','char'); % 'f' = move forward a row & take data
    pause(.05)
    flushinput(obj);
    fwrite(obj, 's', 'char');
    f = ReadFromSerial(obj);
    f = str2double(f);
    H(k, m) = f;
  end
  for w = 1:nRows
        fwrite(obj,'u','char');
        pause(.05)
  end
    fwrite(obj,'l','char');
    pause(.05)
end

for n = 1:nColumns
fwrite(obj,'r','char');
pause(.05)
end


fwrite(obj, 'q', 'char');

figure
imagesc(H)
colorbar
caxis([0 1000])
%fclose(obj);  
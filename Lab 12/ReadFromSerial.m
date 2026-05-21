function  strVal = ReadFromSerial(obj)
% function  strVal = ReadFromSerial(obj)

pause(0.05);
tic
% wait until we have at least 3 bytes
while obj.BytesAvailable<3
    pause(0.01); % wait a bit
    % if we waited more than 1 sec, there is a problem;
    % time out and send back 8190
    if (toc>1) 
        strVal = char('8','1','9','0',',');
        return
    end
end


c = fread(obj,obj.BytesAvailable);
strVal = char(c);

return
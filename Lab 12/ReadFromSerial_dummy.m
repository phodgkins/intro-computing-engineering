function  strVal = ReadFromSerial_dummy(obj)
% function  strVal = ReadFromSerial_dummy(obj)

% ------- the "real" code -------
% reads characters '1', '2', etc one at a time
% from serial port
% pause(0.05),
% while obj.BytesAvailable<3
%     pause(0.01); % wait a bit
% end
% c = fread(obj,obj.BytesAvailable);
% strVal = char(c(1:end-1));

% ------- the "dummy" code -------
% generates 2-4 random digits, convert to char, and 
% sends back as character vector
strVal = [];
for k =1:randi([2,4],1,1)
    r = randi(9,1,1);
    strVal = [strVal; num2str(r)];
end
% add a comma at the end
strVal = [strVal; ','];

return
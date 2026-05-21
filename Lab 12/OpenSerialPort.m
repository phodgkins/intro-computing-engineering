function obj = OpenSerialPort(comPort)
% function obj = OpenSerialPort(comPort)
% opens serial port and returns object
% calling example
% obj = openSerialPort('COM3');

% write code that will close any open serial ports
% before opening a new one...
try
    fclose(instrfind('Status','open'))
catch 
    err = 'no serial port open'
end

obj = serial(comPort);
set(obj,'DataBits',8);
set(obj,'StopBits',1);
set(obj,'BaudRate', 230400);
set(obj,'Parity','none');
fopen(obj);

return
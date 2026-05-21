function obj = OpenSerialPort_dummy(comPort)
% function obj = OpenSerialPort_dummy(comPort)
% DUMMY opens serial port and returns object
% calling example
% obj = openSerialPort('COM3');

% ------  here is the "real" code ------
% obj = serial(comPort);
% set(obj,'DataBits',8);
% set(obj,'StopBits',1);
% set(obj,'BaudRate', 230400);
% set(obj,'Parity','none');
% fopen(obj);

% ------  here is the "dummy" code ------
% write a text file which will catch the commands we write
filename = sprintf('%s_dummy.txt',comPort);
obj = fopen(filename,'wt');

return
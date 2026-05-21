
% let's say we want to find the average value in column 3 of each data
% file.  This file uses a graphical user interface (GUI) element to do that
% for each file
clear

% manually select the file name
fname = uigetfile('*.txt');  % graphical tool for selecting file

% load the data
data = load(fname); 

% take the average 
mnValue = mean(data(:,3));

% print a message
fprintf('Mean value for file %s is %0.5f\n',fname,mnValue);


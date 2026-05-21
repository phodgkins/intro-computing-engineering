% Lab11.m

%% Problem 1
mycellcolumn = {'abc';42;1:2:5;'bob'};
mycellmat = {'abc',42;1:2:5,'bob'};

%% Problem 2
load cityNames.mat
longestName = cityNames(1);
numCities = length(cityNames);

for i = 1:numCities
    if strlength(cityNames(i)) > strlength(longestName)
        longestName = cityNames(i);
    end
end

longestName = string(longestName);

fprintf("Longest City Name: %s and the number of cities is %0.0f\n",...
        longestName, numCities);
    
%% Problem 3

infoC{1} = {'Eliza', 'Hodgkins', 92101, 3.3};
infoC{2} = {'Jesse', 'Dotson', 21100, 3.5};


infoS(1).firstName = 'Eliza';
infoS(2).firstName = 'Jesse';
infoS(1).lastName = 'Hodgkins';
infoS(2).lastName = 'Dotson';
infoS(1).id = 92101;
infoS(2).id = 21100;
infoS(1).gpa = 3.3;
infoS(2).gpa = 3.5;

%% Problem 4
workDir = pwd;
cd dataFiles;
dirStruct = dir;
numFiles = length(dirStruct);
sprintf("Number of files: %0.0f", numFiles)

bytes = [dirStruct.bytes];
largestBytes = bytes(1);

for n = 1:numFiles
    if bytes(n) > largestBytes
        largestBytes = bytes(n);
        fileNumber = n;
    end
end

longName = dirStruct(fileNumber).name;

sprintf("Longest File: %s", longName);

ls;
%% Problem 5

cd dataFiles;

for n = 3:numFiles
    fileName = dirStruct(n).name;
    data = load(fileName);
    meanVec(n-2) = mean(data(:, 3));
end

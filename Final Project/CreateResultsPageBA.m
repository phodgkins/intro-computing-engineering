function CreateResultsPageBA
% This function creates the results text file for batting average

% create and open the file
fid = fopen('BaResults.txt', 'w');

fprintf(fid, "Best Fits per Position for Batting Average, 2000-2018\n");

% feed each position's data into the TestAllFits function
  % setup time vector for use in each function
  
     time = (0:18);
     
  % First Base
  fprintf(fid, "\nFirst Base: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("1B.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);

  % Second Base
   fprintf(fid, "\nSecond Base: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("2B.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);
    
  % Third Base
   fprintf(fid, "\nThird Base: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("3B.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);   
    
 % Shortstop
  fprintf(fid, "\nShortstop: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("SS.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);   
   
 % Catcher
  fprintf(fid, "\nCatcher: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("C.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);
    
 % Left Field
  fprintf(fid, "\nLeft Field: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("LF.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);    
    
 % Center Field
  fprintf(fid, "\nCenter Field: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("CF.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);    
    
 % Right Field
  fprintf(fid, "\nRight Field: \n");
  
   % Get Best Fit results
   
    cd datafiles
       BatAvg1B = csvread("RF.csv");
       BatAvg1B(1,:) = [];
    cd ..
    
    posAvg = FindAvg(BatAvg1B);
    [trueRSq, trueFitName, trueFit] = TestAllFits(time, posAvg);
    
  % Print Results
    
    PrintResults(trueRSq, trueFitName, trueFit, fid);  
    
% Close the file
   fclose(fid);
end

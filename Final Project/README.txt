Topic: Fitting Data to Baseball Offensive Statistics
Author: Pippa Hodgkins
Date: May 10th 2019

Overview: 
 Instructions for this program:
    This code can be used to compare the average batting averages per 
    position in baseball over the last 19 seasons and the average home
    runs per position in baseball over the last 19 seasons. 

 How to run the code:
    Unzip the functions and data and import them into your current MatLab 
    directory. Do not rename the datafiles folder or move the files in the 
    folder! It will mess up the ability of the code to read the data files
    Once you open Baseball.mlapp, you can run the code and then choose 
    each position to compare. If you want to print the results, hit the 
    button at the bottom and the results text files will be saved in your 
    current directory. 

 Check your results:
    If you want to check that the functions are running correctly, 
    compared the first base graphs and the first base results to the
    example screenshots in the 1BExample folder.



Output Files:
  BaResults.txt - contains the best fits, rSquares, and the yFit vectors
                  for each positions average batting average

  HrResults.txt - contains the best fits, rSquares, and the yFit vectors
                  for each positions home runs


Function Descriptions:

    BAButtonPushed- takes the matrix of the total batting averages and
                    plots the averages per season and the best fit line 
                    that TestAllFits computes


    BestRSq- finds the largest rSquared value from the vector of rSquared 
             values and returns that rSquared value and its index in the 
             rSqVector


    CreateResultsPageBA- creates the results text file for batting average


    CreateResultsPageHR- creates the results text file for home runs


    ExponentialFit- fits an exponential model to the data


    FindAvg- finds the average batting statistic per season given the 
             matrix result of the position's csv file and then returns a 
             vector of the averages
    

    HRButtonPushed- takes the matrix of the total home runs and plots
                    the average home runs per season and the best fit line 
                    that TestAllFits computes


    MyPolyfit- creates a polynomial fit of the order polyOrder that is 
               fitted to the x and y vectors


    PowerFit- fits a power law to the data


    PrintResults- takes all of the data and writes the results to the text 
                  file passed into the function


    StringBestFit- takes the index of the lowest RSq value and then assigns
                   the corresponding string labeling the polynomial order


    TestAllFits- tests all possible polyfits from polyorders 1-10 and the 
                 power and exponential fits and then calls the function 
                 BestRSq to find the best fit. Also calls the function 
                 StringBestFit to output the string which labels the best 
                 fit for the data


    BaseballEdited- Runs the Baseball app to compare the results of the
                    data
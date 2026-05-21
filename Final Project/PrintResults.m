function PrintResults(trueRSq, trueFitName, trueFit, fid)
% This function takes all of the data and writes the results to 
% a text file passed into the function

% Prints Best Fit Name

  fprintf(fid, "\tBest Fit: %s\n", trueFitName);
  
% Prints rSquared value

  fprintf(fid, "\trSquared: %0.4f\n", trueRSq);
  
% Prints the yFit vector
   
  fprintf(fid, "\n\tyFit values for x = 0:18\n");
  
  for n = 1:length(trueFit)
      fprintf(fid, "\t\t %0.0f\t   %0.4f\n", (n-1), trueFit(n));
  end
  
  fprintf(fid, "\n");
end

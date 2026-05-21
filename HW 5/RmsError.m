function err = RmsError(y1,y2)
 % function calculates the root mean square error between two vectors
 
 % check if the two vectors are the same length and have a length greater
 % than one
 
 err = 0;
 
 N = length(y1);
 
 if length(y1) ~= length(y2)
     err = NaN;
     return
 end
 
 if ((length(y1) <= 1) || (length(y2) <= 1)) 
     err = NaN;
 end
 
 err = sqrt((1/N) * sum((y1 - y2).^2));
end
 
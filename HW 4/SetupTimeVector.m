function tvec = SetupTimeVector(npoints,Fs)
% function tvec = SetupTimeVector(npoints,Fs)
% returns a vector 'tvec' of times in seconds,
% of length npoints, starting at t=0 and 
% spaced apart by 1/Fs seconds

% Pippa Hodgkins

tvec = zeros(1,npoints);

for t = 1:npoints
    
  if (npoints <= 0) || (Fs <= 0)
      tvec = zeros(1,npoints);
  elseif t == 1
      tvec(t) = 0;
  else
      tvec(t) = tvec(t-1) + (1/Fs);
  end
  
end
      


return
function instBPM = CalcInstHR(tvec,iPk)
% function instBPM = CalcInstHR(tvec,iPk)
% given a time vector tvec and list of samples for peaks,
% returns a vector instBPM with the instantaneous beats per minute

instBPM = zeros(1, (length(iPk)-1));
instBPS = zeros(1, (length(iPk) -1));

if (length(iPk) < 2)
    instBPM = 0;
end

for t = 1:(length(iPk)-1)
   p1 = iPk(t+1);
   p2 = iPk(t);
   instBPS(t) = 1 / (tvec(p1) - tvec(p2));
   instBPM = instBPS * 60;
end



   
% your code (and name) here!


return

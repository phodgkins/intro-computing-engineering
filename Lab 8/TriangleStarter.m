
% some parameters
f0 = 2;
Fs = 1000;
Tsec = 1;

amp = 1;  % if amp=1; triangle wave goes from -1 to +1

nTerms = 50;  % change this if you want!

 %build up a matrix where each column is a cosine.
 % basically just like problem 1, but in a loop...
F = [];
for k =1:nTerms
    % get the new column   
    thisTerm = MakeTone(k,Fs,Tsec)];
    
    % concatenate each tone to make big
    % matrix F
    F(:,k) = thisTerm; 
end  

% calculate a vector with the amplitudes a_n, for all the n 
% this should implement formula 1.2 in the writeup
% and can either be done with or without a 'for' loop
for n = 1:nTerms
   a(n) = (4*amp*(1-(-1)^n)) / (pi^2 * n^2);
end


% now, calculate the result and plot!

y = F*a;
figure,plot(y)
title('Fourier result')

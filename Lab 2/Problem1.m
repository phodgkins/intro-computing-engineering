% Pippa H. ES2Lab2 Problem 1

[y,fs] = audioRead('EntertainerStart.wav'); % assigns y = audio signal

plot(y) % plots the audio signal

soundsc(y,fs) % plays the recording

clipDuration = length(y) / fs % computes the length in seconds of the audio

CharacterizeSignal(y) % Computes the Peak-to-Peak and Root-Mean-Square amplitude of y

fade = SimpleFade(length(y)); % calculates a vector fade

y2 = y.*fade; % calculates a vector y2 which applies the fade effect to the audio file

soundsc(y2,fs) % plays the newly faded audio file

% when running CharacterizeSignal for both the original audio and the new
% the p2p remains the same at 1.5332, but the rms changes from 
% 0.2313 to 0.2052


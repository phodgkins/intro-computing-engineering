% Pippa H. ES2Lab2 Problem 1

[y,fs] = audioread('EntertainerStart.wav'); % assigns y = audio signal

plot(y) % plots the audio signal

soundsc(y,fs) % plays the recording

clipduration = length(y) / fs % computes the length in seconds of the audio



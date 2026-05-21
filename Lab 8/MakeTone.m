function tone = MakeTone(f,Fs,tsec)
% function tone = MakeTone(f,Fs,tsec)
% creates a musical tone which can be played back using soundsc
% Inputs:
%   f: desired frequency in Hz.  A concert is 440 Hz; middle C is 261 Hz
%   Fs: sampling rate in Hz.  8000 is a good choice
%   tsec:  length of tone, in seconds

% some notes: a flute sound typically contains the fundamental at frequency f (say, 440 Hz) and then
% overtones at integer multiples (2f, 3f, 4f, etc.).  Typically for a
% flute, the amplitude of each overtone might drop by 50% from the previous
% (lower) tone.

% get time spacing between samples from Fs

% set up time vector, from 0 to tsec using the spacing from above

  time = linspace(0,tsec, Fs);

% set up a cosine at frequency f, following Eq 1 from lab writeup
tone = cos(2*pi*time*f);%  make it into a column

tone = tone(:);

return
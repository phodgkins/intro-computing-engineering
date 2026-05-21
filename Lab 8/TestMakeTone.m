% Test MakeTone

  Fs = 8000;

  f0 = MakeTone(440, Fs, 1);
  f1 = MakeTone(880, Fs, 1);
  f2 = MakeTone(1320, Fs, 1);
  f3 = MakeTone(1760, Fs, 1);
  
  soundsc(f0, Fs);
  soundsc(f1, Fs);
  soundsc(f2, Fs);
  soundsc(f3, Fs);

%%  
  
  F(:, 1) = f0;
  F(:, 2) = f1;
  F(:, 3) = f2;
  F(:, 4) = f3;
  
  a = [1; 0; 0; 0];
  
  y = F*a;
  
  soundsc(y, Fs)
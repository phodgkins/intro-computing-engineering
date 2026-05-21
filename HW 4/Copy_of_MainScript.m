%% Main Script by Pippa Hodgkins

% read in the data
  load ecgMotionArtifact.mat

% set up time vector
  tvec = SetupTimeVector(length(ecgData),Fs);

% find samples for all the peaks
  iPeaks = FindEcgPeaks(ecgData, 1050);

% find instantanous HR
  instBPM = CalcInstHR(tvec, iPeaks);

% find stats and set up output string
  output = CalcStats(instBPM);

% plot the data, with peaks overlaid
  subplot(2, 1, 1);
  hold on
    plot(tvec, ecgData);
    plot(tvec(iPeaks), ecgData(iPeaks), 'or');
  
  xlabel('Time, sec')
  ylabel('ECG signal, A/D units')
  
  title(output);
  
  hold off
  
  subplot(2, 1, 2)
  plot(instBPM, '--s');
  
  xlabel('Beat #')
  ylabel('Instantaneous HR, BPM')
  
% set up output filename, and save jpeg file
  
  saveas(gcf, 'MainScript.jpeg');
  
  


%% Main Script by Pippa Hodgkins

% read in the data
  load ecgClean.mat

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
  
  
%% Discussion

   % 1) When you set the threshold equal to 0, almost every single data
   % point is quantified as a peak, so the graph is covered in the red
   % circles denoting the peaks. Additionally, since there are so many
   % peaks the instantaneous heartrate is much higher.
   
   % 2) When you set the threshold equal to 1120, the plot of time vs ecg
   % data does not change significantly. However, the plot of the
   % instantaneous heartrate does change significantly, as now the
   % instantaneous heart rate does fluctuate rather wildly. These values
   % are not entire believable though, as at some points the instantaneous
   % heart rate changes from close to 70 down to 20 and back up to near 70
   % in the span of three beats. The mean heart rate is 64 and the median
   % is 73. For this dataset, the median is a more accurate representation
   % of the instantaneous heart rate, as the mean is affected by lower
   % lying outliers
   
   % 3) A good threshold range is above 1050 and below 1200, as all of the
   % peaks in the data set are within that range, accounting for all high
   % and low outliers. 
   
   % 4) When running the data from ecgMotionArtifact, there is an abundance
   % of peaks between 10 and 15 seconds, probably caused by the patient's
   % motion. This outlying rash of peaks artificially increases the mean by
   % 30 fold, as the mean skyrockets from around 70 to close to 3800. The
   % median is also artificially inflated, with the value being close to
   % 3600. In this case, neither of the two values is particularly
   % accurate, but the median is slightly closer to the true value.
   
   % 5) A good choice for the threshold in this case would be 1100, which
   % would just barely exclude the data disruption from the patient's
   % movement, while also excluding the minimum amout of points from the
   % rest of the data when the patient was still.
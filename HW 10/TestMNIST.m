% TestMNIST.m

%% Code
% load in data
load mnistData.mat

% Initialize Parameters
Par.maxIter = 100;
Par.nClus = 10;
Par.isMedian = false;

% Calls KmeansCore for 10
ClusInfo10 = KmeansCore(imagesData, Par);

figure(1)
for imgNum = 1:10 
      newImg = reshape(ClusInfo10.centerVecs(:,imgNum),[28,28])'; % transpose turns sideways 
      subplot(4,4,imgNum);
      imagesc(newImg);
	  colormap gray
      title(num2str(imgNum))
      pause(0.5)
end

% calls KmeansCore for 16
ClusInfo16 = KmeansCore(imagesData, Par);

figure(2)
for imgNum = 1:10 
      newImg = reshape(ClusInfo16.centerVecs(:,imgNum),[28,28])'; % transpose turns sideways 
      subplot(4,4,imgNum);
      imagesc(newImg);
	  colormap gray
      title(num2str(imgNum))
      pause(0.5)
end

 figure(3)
 plot(ClusInfo16.sumDist)
 title("Plotted sum of distances for 16 clusters")
 xlabel("Number of Clusters");
 ylabel("Summed Distance");
 
 %% Discussion #1
 % The line plot of the summed distances shows the curve of the
 % total summed distances from the center vector per number
 % of clusters, with the curve decreasing exponentially from 5
 % clusters to 9 clusters, then remaining fairly static
 
 %% Discussion #2
 % 16 clusters is slightly more accurate than 10 clusters.
 % However, the difference in accuracy between the two different
 % plots is minimal, and sometimes the 16 plot is still not
 % entirely accurate. As seen on the line plot of the summed
 % differences, having 16 clusters generally creates a more
 % accurate plot than 10 clusters, but the plot itself is 
 % generally not that accurate
 
 %% Discussion #3
 % Automatically identifying handwritten digits could be 
 % incredibly useful when processing checks; if a computer
 % program could identify the digits written on the check 
 % then there wouldn't be the need for a teller to check the 
 % amount on the check, and the check's balance could be 
 % processed instantaneously, as opposed to having a human
 % being hand processing the value.
% Test3Clus.m
% Tests the KmeansCore function with 3 clusters

%% Code (Original)
% loads in data
   load threeClusTest.mat

% Sets up parameter Struct
   Par.nClus = 3;
   Par.maxIter = 100;
   Par.isMedian = false;
   
% Calls KmeansCore
   ClusInfo = KmeansCore(data2d,Par);
   
% plots the true clusters vs the new clusters on different subplots
   subplot(2, 2, 1)
   gscatter(data2d(1,:),data2d(2,:),trueCluster)
   title("True Clusters");
   xlabel("Feature 1")
   ylabel("Feature 2")
   
   subplot(2, 2, 2)
   gscatter(data2d(1,:),data2d(2,:),ClusInfo.clusIds)
   title("Calculated Clusters");
   xlabel("Feature 1")
   ylabel("Feature 2")

 %% Code (Wrapper)
 
   [GoodClusInfo,BadClusInfo] = KmeansWrapper(data2d,Par,20);
 
   subplot(2, 2, 3)
   gscatter(data2d(1,:),data2d(2,:),GoodClusInfo.clusIds)
   title("Good Clus Info");
   xlabel("Feature 1")
   ylabel("Feature 2")
   
   subplot(2, 2, 4)
   gscatter(data2d(1,:),data2d(2,:),BadClusInfo.clusIds)
   title("Bad Clus Info");
   xlabel("Feature 1")
   ylabel("Feature 2")
   
%% Discussion #1
% The accuracy of the clusters depends heavily on the initial
% cluster guesses. If two of the guesses are too close to the
% center of one cluster, then the data around the cluster
% that did not recieve a close center guess will be randomly
% split towards different clusters, heavily affecting the 
% makeup of the clusters and skewing the clusters away from the
% true data groupings. The colors of the data groupings will
% vary depending on the order of the inital centers of the 
% clusters in the centeredVecs vector

%% Discussion #2
% The Good Clus Info tends to match the true clusters much more
% consistently than the randomly calculated cluster. However,
% the Bad Clus info is almost always terrible, with the 
% clusters rarely ever matching the true clusters. It is possible
% for the Good Clus info to still be pretty unevenly matched
% depending on the accuracy for the intial guesses, but it is 
% very unlikely
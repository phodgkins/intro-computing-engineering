%% 4
load("mnist_067.mat")

% Project data points
[coeffs,score] = pca(data_067);

projected_data = score(:,1:2);

% run k_means
optimal_clustering = kmeans(projected_data,3,'Replicates',100);

gscatter(projected_data(:,1),projected_data(:,2),optimal_clustering)


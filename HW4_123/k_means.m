function [labels, E] = k_means(data, num_clusters, replicates)
% Initialization
% Need random centers to begin with- pick num_clusters data points from 
% data at random

num_datapoints = numel(data(:,1));

idx = randperm(num_datapoints,num_clusters);
centers = data(idx(1),:);

c = 2;
while (c <= num_clusters)
    new_centers = [centers; data(idx(c),:)];
    centers = new_centers;
    c = c+1;
end

% now should have num_clusters unique centers

% convergence step

% default error value
E = zeros(1,replicates);

% waiting for convergence
labels = zeros(1, num_datapoints);

% convergence statement
for q = 1:replicates
    % we were told that this k_means should be sufficient for K = 2
    cluster_one = zeros(1,2);
    cluster_two = zeros(1,2);

    % iterate through every data point
    for i = 1:num_datapoints
        curr_point = data(i,:);
        mins_array = ones(1,num_clusters);
        % find the mins
        for j = 1:num_clusters
            mins_array(j) = norm(curr_point - centers(j,:));
        end
        % find which cluster had the smallest min and assign clusters
        [min_value, min_index] = min(mins_array);
        if (min_index == 1)
            cluster_temp = [cluster_one; data(i,:)];
            cluster_one = cluster_temp;
            labels(i) = 1;
        else
            cluster_temp = [cluster_two; data(i,:)];
            cluster_two = cluster_temp;
            labels(i) = 2;
        end
    end

    % update the centers
    centers(1,1) = mean(cluster_one(2,1));
    centers(1,2) = mean(cluster_one(2,2));
    centers(2,1) = mean(cluster_two(2,1));
    centers(2,1) = mean(cluster_two(2,2));

    % Calculate error
    error_term1 = 0;
    num_cluster_one = numel(cluster_one(:,1));
    for k = 2:(num_cluster_one-1)
        error_term1 = error_term1 + norm((cluster_one(k,:) - centers(1,:)))^2;
    end

    error_term2 = 0;
    num_cluster_two = numel(cluster_two(:,1));
    for m = 2:(num_cluster_two-1)
        error_term2 = error_term2 + norm((cluster_two(m,:) - centers(2,:)))^2;
    end

    E(q) = error_term1 + error_term2;

end
end







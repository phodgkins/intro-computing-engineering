%% 3b
load("gaussian.mat");

[labels, E] = k_means(X,2,10);

gscatter(X(:,1), X(:,2), labels)

plot((1:10),E)
%% 3c

load("ellipses.mat");

[labels1, E1] = k_means(X,2,10);

gscatter(X(:,1), X(:,2), labels1)

plot((1:10),E1)
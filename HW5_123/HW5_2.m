%% 2
load("Moon.mat")
load("Moon_Label.mat")

%% 2a

similarity_matrix = zeros(1000,1000);
% discvovered optimal sigma based on visual confirmation of plotted
% clustering- did a range of [0.01, 0.1, 1, 10, 100]
sigma = 0.1;

% construct W (similarity matrix)
for i = 1:1000
    for j = 1:1000
        interior = pdist(([x(i,:);x(j,:)]));
        difference_squared = (interior)^2;
        inner = (difference_squared/(2*sigma^2));
        similarity_matrix(i,j) = exp(-inner);
    end
end

% construct D
D = zeros(1000,1000);

for i = 1:1000
    D(i,i) = sum(similarity_matrix(i,:));
end

L = D - similarity_matrix;

%% 2c
[eigvecs, eigvals] = eig(L);

idx = kmeans(eigvecs(:,2),2);

subplot(2,1,1);
gscatter(x(:,1),x(:,2),y)

subplot(2,1,2); 
gscatter(x(:,1),x(:,2),idx)

%% 2d

figure;
gscatter(eigvecs(:,2), eigvecs(:,3),y);
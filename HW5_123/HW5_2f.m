%% 2f
load("concentric_circles.mat")
load("concentric_circles_label.mat")

%% 2a

similarity_matrix = zeros(189,189);
% discvovered optimal sigma based on visual confirmation of plotted
% clustering- did a range of [0.01, 0.1, 1, 10, 100]
sigma = 0.1;

% construct W (similarity matrix)
for i = 1:189
    for j = 1:189
        interior = pdist(([X(i,:);X(j,:)]));
        difference_squared = (interior)^2;
        inner = (difference_squared/(2*sigma^2));
        similarity_matrix(i,j) = exp(-inner);
    end
end

% construct D
D = zeros(189,189);

for i = 1:189
    D(i,i) = sum(similarity_matrix(i,:));
end

L = D - similarity_matrix;

%% 2c
[eigvecs, eigvals] = eig(L);

idx = kmeans(eigvecs(:,2),3);

subplot(2,1,1);
gscatter(X(:,1),X(:,2),labels)

subplot(2,1,2); 
gscatter(X(:,1),X(:,2),idx)

%% 2d

figure;
gscatter(eigvecs(:,2), eigvecs(:,3),labels);
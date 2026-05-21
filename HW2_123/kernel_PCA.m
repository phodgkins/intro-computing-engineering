% -------------------------------------------------------------------------
% This code implements the Kernel PCA using The Gaussian Kernel
% -------------------------------------------------------------------------
function [Y,V] = kernel_PCA(X)
% The convention is that the data is n points in dimensions
% The rows are the data points and the columns are the features
% Construct the Kernel
% K(x,y) = exp(-||x-y||^2/(2*sigma)^2)
% The construction here is for illustration (the code can definitely be
% vectorized for efficiency)
% K is n times n matrix, sigma is the Kernel parameter
n = size(X,1);
sigma = 2;
K = zeros(n,n);
for i= 1:n
    for j = 1:n
        tmp = norm(X(i,:)-X(j,:))^2/(2*sigma^2);
        K(i,j) = exp(-tmp);
    end
end
K = 0.5*(K+K');
% Center the Kernel
% Define (1/n)*1 where 1 is the matrix of ones
ones_matrix = (1/n)*ones(n,n);
K = K-ones_matrix*K-K*ones_matrix+ones_matrix*K*ones_matrix;
K = real(K);
% Find eigenvalues and eigenvectors of K
[V,Lam ] = eig(K);
V = real(V);
% Scaled eigenvalues matrix
D = Lam/n;
% Finally project to r principal components
r = 2;
Y = zeros(n,1);
for k = 1:r
    Y(:,k) = K*V(k,:)';
end
end










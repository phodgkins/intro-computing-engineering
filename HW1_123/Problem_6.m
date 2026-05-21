% -------------------------------------------------------------------------
% This script show how to read and show an image in MATLAB
% Example Image: panies.jpg
% -------------------------------------------------------------------------
% Read the image and store it as matrix A
Panises = imread('panises.jpg');
A = double(Panises);
% Finding the Singular value decomposition of A
[U,S,V] = svd(A);
% Plotting a matrix as an image
%figure
%colormap(gray)
%imagesc(A)
%axis off

% 6b
rank(A);

% 6c
sigma = svd(A);
S_collapsed = sort(sigma, 'descend');
plot(S_collapsed)
%% Part D
[U,S,V] = svds(A,10, 'largest');
A_hat_10 = U*S*transpose(V);
imagesc(A_hat_10)
%% Part Ea
[U,S,V] = svds(A,25, 'largest');
A_hat_25 = U*S*transpose(V);
imagesc(A_hat_25)
%% Part Ec
[U,S,V] = svds(A,100, 'largest');
A_hat_100 = U*S*transpose(V);
imagesc(A_hat_100)
%% Part Eb
[U,S,V] = svds(A,50, 'largest');
A_hat_50 = U*S*transpose(V);
imagesc(A_hat_50)
%% Part F
current_min_norm = 100000000000000;
min_k = 1;

for i = 1:500
    new_norm = sum(svds(A,i,'largest')) / sum(svd(A));
    if (new_norm < current_min_norm)
        min_k = i;
        current_min_norm = new_norm;
    end
end
min_k





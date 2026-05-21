
%% 7b
load('gaussian_noisy.mat')
[principal_components, eigvals] = myPCA(X);

p1 = principal_components(:,1);
p2 = principal_components(:,2);

% p1 = [-0.8667;0.4989]
% p2 = [0.4989;0.8667]

percent_var_p1 = (eigvals(1,:) / sum(eigvals)) * 100;
percent_var_p2 = (eigvals(2,:) / sum(eigvals)) * 100;

% Essentially, 93.94% of the variance can be explained by the first
% principal component, and only 6.06% can be explained by the second

%% 7C
load('uniform_noisy.mat')
[principal_components, eigvals] = myPCA(X);

p1 = principal_components(:,1);
p2 = principal_components(:,2);

% p1 = [-0.8667;0.4989]
% p2 = [0.4989;0.8667]

percent_var_p1 = (eigvals(1,:) / sum(eigvals)) * 100;
percent_var_p2 = (eigvals(2,:) / sum(eigvals)) * 100;

% Essentially, 52.7% of the variance can be explained by the first
% principal component, and 47.29% can be explained by the second

%% 8a
load('mnist_067.mat')
X = pca(data_067);
component_1 = X(:,1);
component_2 = X(:,2);

a = zeros(2,1);
test = zeros(2, 21072);

a(1,1) = (data_067(1,:))*component_1;
a(2,1) = (data_067(1,:))*component_2;

test(:,1) = a;

for i = 2:21072
    a = zeros(2,1);
    a(1,1) = (data_067(i,:))*component_1;
    a(2,1) = (data_067(i,:))*component_2;
    test(:,i) = a;
end

s = gscatter(test(1,:), test(2,:), label_067);

% see plot on final page

% This is decent low-dimensional representation, as the three digits remain
% fairly grouped with some overlap towards the center of the center
%% 8b
E = zeros(1,1);
X_axis = ones(1,1);
u_hat_u_hat_transpose_1_component = X(:,1:1)*transpose(X(:,1:1));

reconstructionError_1_component = zeros(21072,1);

for i = 1:21072
    reconstructionError_1_component(i) = (norm(((transpose(data_067(i,:))) - u_hat_u_hat_transpose_1_component*(transpose(data_067(i,:))))))^2;
end

E1 = 1/21072 * sum(reconstructionError_1_component);

E(1) = E1;

for j = 10:10:300
X_axis(end+1) = j;
u_hat_u_hat_transpose_j_component = X(:,1:j)*transpose(X(:,1:j));

reconstructionError_j_component = zeros(21072,1);

for i = 1:21072
    reconstructionError_j_component(i) = (norm(((transpose(data_067(i,:))) - u_hat_u_hat_transpose_j_component*(transpose(data_067(i,:))))))^2;
end
E2 = 1/21072 * sum(reconstructionError_j_component);
E(end+1) = E2;
end

plot(E,X_axis);
% whoops, accidentally plotted it inverted

% Essentially, the average reconstruction error decreases the more
% components you add; however, it decreases at at decreasing rate, and as
% such the difference between 1 and 10 principal components is far greater
% than the difference between 200 and 300 principal components.
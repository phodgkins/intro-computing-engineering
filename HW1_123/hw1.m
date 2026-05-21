%% Question 2
A1 = [1, 0, 0, 0; 0, 20, 0, 0; 1, 0, 0, 7];

[U1, E1, V1] = svd(A1)

%% Question 4

% Part A

% Implementing the power method
load('A_test.mat');
C = transpose(A_test)*A_test;

% initial eigenvector guess
q = rand(800,1);

% error tolerance and initial error
tol = 0.001;
err = 1;
eigval1 = 1;

% while loop
while err>eps
    z = C*q;
    eigval2 = max(abs(z));
    q = z/eigval2;
    err = abs(eigval1-eigval2);
    eigval1 = eigval2;
end

% largest singular value
sigma = sqrt(eigval1);

%sigma
%q


% Part B

% Checking SVD
[U,E,V] = svd(C);
v1 = U(:,1);
computedSigma = E(1,1)

if (sigma == computedSigma)
    fprintf('sigma match\n')
else
    fprintf('not quite\n')
end

if (v1 == q)
    fprintf('eigenvecs match\n')
else
    fprintf('not quite\n')
end

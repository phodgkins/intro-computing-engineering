%% 2
load("U.mat");
load("x.mat");

one_dim = zeros(1000,1);
%% 2a

e1 = zeros(1000,1);
e1(1) = 1;

% coordinates of e1 w/respect to U
e1_coords = U\e1;
scatter(e1_coords,one_dim);


%% 2b
c = U\x;
scatter(c,one_dim);

%% 2c
Z = randn(60,1000);

A = (1/(sqrt(60)))*Z;

b = A*c;

%% 2d
c_hat = IH(A,b,3);

scatter(c,one_dim,'red','filled','d');
hold on;
scatter(c_hat,one_dim,'blue');

%% 2e
x_hat = U*c_hat;
scatter(x,one_dim,'red','filled','d');
hold on;
scatter(x_hat,one_dim,'blue');


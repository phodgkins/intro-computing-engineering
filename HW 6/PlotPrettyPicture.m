% PlotPrettyPicture.m
% Plots the calculated value of V for a = pi/2, b = 0, c = 0, and k = 1,
% using the imagesc command, the surfc command, and contourf command

V = PrettyPicture(pi/2, 0, 0, 1);

imagesc(V);

xlabel("X Values");
ylabel("Y Values");

caxis([-4 4]);

figure

surfc(V);

shading flat;
colorbar;

zlabel("V(x,y)");
xlabel("X Values");
ylabel("Y Values");

figure

contourf(V, 7);

%clabel(V);

colorbar;

xlabel("X Values");
ylabel("Y Values");


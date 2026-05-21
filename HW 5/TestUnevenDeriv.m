% TestUnevenDeriv.m
% Tests if the GradientUneven function works properly

%% First Test
y = @(x) 3*x.^4 - 1.1*x.^2 + 4;

x = [1:0.1:5];

y0 = y(x);

myDeriv = GradientUneven(y0, x);

calcDeriv = gradient(y0,x);

error = RmsError(myDeriv, calcDeriv);

fprintf("RmsError between my derivative and gradient:%1.20f\n", error);

%% Second Test

mathDeriv = @(x) 12*x.^3 - 2.2*x;

x1 = [0.15 0.17 0.18 0.21 0.23];
y1 = y(x1);

exactAnswer = mathDeriv(x1);

myAnswer = GradientUneven(y1, x1);

calcAnswer = gradient(y1, x1);

error1 = RmsError(myAnswer, calcAnswer);

fprintf("RmsError between my derivative and calculated:%1.20f\n", error1);


x2 = [0.1500 0.1502 .1503 .1507 .1509];
y2 = y(x2);

exactAnswer2 = mathDeriv(x2);

myAnswer2 = GradientUneven(y2, x2);

calcAnswer = gradient(y2, x2);

error2 = RmsError(myAnswer2, calcAnswer);

fprintf("RmsError between my derivative and calculated (4x smaller): %1.20f\n", error2);

%% Discussion
% For my script, the error is exactly zero. However, why the error in
% another function might possibly be not equal to zero is due to the
% storage of floating point numbers in matlab. Because matlab can't exactly
% store floating point numbers, the error will be small enough to be
% encompassed by floating point error

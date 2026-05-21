% IntegrationProblem.m
% calculates the integral of three different symbolic math equations

%% Part 1

% defines the equations as symbolic math equations
syms x

f0 = sin(x);
f1 = sin(1/x);
f2 = 1/(1 + 2*x + x^3);

% plots each equation on the interval of -2 to 2
subplot(3, 1, 1)
fplot(f0, [-2 2])
title("sin(x)")
xlabel("x value")
ylabel("y value")

subplot(3, 1, 2)
fplot(f1, [-2 2])
title("sin(1/x)")
xlabel("x value")
ylabel("y value")

subplot(3, 1, 3)
fplot(f2, [-2 2])
title("1/(1 + 2*x + x^3)")
xlabel("x value")
ylabel("y value")

% calculates the symbolic math integral of each equations
i0 = int(f0, x, 0.05, 1);
i1 = int(f1, x, 0.05, 1);
i2 = int(f2, x, 0.05, 1);

% prints the integral of each equation
pretty(i0)
pretty(i1)
pretty(i2)

% converts each integral to a double precision number
d0 = vpa(i0);
d1 = vpa(i1);
d2 = vpa(i2);

% prints each value to screen
fprintf("Integral of sin(x): %0.4f\n", d0);
fprintf("Integral of sin(1/x): %0.4f\n", d1);
fprintf("Integral of 1/(1 + 2*x + x^3): %0.4f\n", d2);

%% Part 2

% defines the functions as annonymous matlab functions
a0 = @(x) sin(x);
a1 = @(x) sin(1./x);
a2 = @(x) 1./(1 + 2*x + x.^3);

% calculates the numerical integral

n0 = integral(a0, 0.05, 1);
n1 = integral(a1, 0.05, 1);
n2 = integral(a2, 0.05, 1);

% prints each value to screen
fprintf("Numerical Integral of sin(x): %0.4f\n", n0);
fprintf("Numerical Integral of sin(1/x): %0.4f\n", n1);
fprintf("Numerical Integral of 1/(1 + 2*x + x^3): %0.4f\n", n2);

%% Discussion
% The symbolic math toolbox can't find a value of integration for f2 is
% because the integral for the equation is such a massive and heinous
% derivative that the computer can't calculate it




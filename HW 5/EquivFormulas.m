% EquivFormulas.m.
% Compares the output of three theoretically equal equations

% defines the equations as symbolic math equations
syms x

f1 = (1 - x)^6;
g1 = expand(f1);
h1 = horner(f1);

% prints the three equations
pretty(f1)
pretty(g1)
pretty(h1)

% redefines the equations as annonymous math equations
f = @(x) (1 - x).^6;

g = matlabFunction(g1);
h = matlabFunction(h1);

x = linspace(0.995, 1.005, 301);

% calculates the values of the equations at x
f = f(x);
g = g(x);
h = h(x);

% plots f vs x and g vs x on the same plot
subplot(2, 1, 1)
hold on
  plot(x, f, 'g', x, g, 'b');
  legend("(1 - x)^6", "x^6 -6x^5 + 15x^4 - 20x^3 + 15x^2 -6x +1")
  title("f vs x and g vs x")
hold off

% plots f vs x and h vs x on the same plot
subplot(2, 1, 2)
hold on  
  plot(x, f, 'g', x, h,'b')
  legend("(1 - x)^6", "x (x (x (x (x (x - 6) + 15) - 20) + 15) - 6) + 1")
  title("f vs x and h vs x")
hold off

%% Discussion
% The reason the results are not exactly the same have to do with the
% inherent error in floating point numbers. The difference in the results
% are only slightly bigger than machine epsilon, suggesting that the
% difference between the two is due to the inability of matlab to store
% exact numbers


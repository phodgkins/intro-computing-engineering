% maxProfit.m calculates the maximum profit to be made from a manufacturing
% process

%% Part 1
syms n p0

totalCost = 200000 + 4*n + 0.005*(n^2);

salesPrice = 100 - 0.001*n;

totalRevenue = salesPrice * n;

hold on

xlabel("# wigits");
ylabel("dollars");

fplot(totalCost, [0 15000]);

fplot(totalRevenue, [0, 15000]);

hold off

profit = totalRevenue - totalCost;

fplot(profit, [0,15000]);

breakpoint = solve(profit == 0, n);

firstDerivative = diff(profit);
secondDerivative = diff(firstDerivative);

extrema = solve(firstDerivative == 0, n);


%% Part 2

syms x p1

f1 = x / (sqrt(1 + x^2));

fplot(f1)

f2 = 1 - (0.5 * (1 + (f1)));

fplot(f2)

f_p1 = 1 - (0.5 * (1 + ((p1 - 130) / (sqrt(30 + (p1 - 130)^2)))));

fplot(f_p1, [80 140]);

newTotalRevenue = p1 * n * f_p1;

newProfit = newTotalRevenue - totalCost;

fsurf(newProfit, [0 15000 80 140]);

%% Part 3

profits10k = subs(newProfit, n, 10000);

fplot(profits10k, [80 140]);

profitDerivative = diff(profits10k);

maxProfits = solve(profitDerivative == 0);

double maxProfits;




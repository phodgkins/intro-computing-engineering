function x = NutritionProblem
% This function computes the amount of each substance required to make a
% recipe with 33 grams of protein, 45 grams of carbohydrates, and 3 grams
% of fat

%% Code

 % Setup the coefficients matrix 
  A = [.36, .51, .13; .52, .34, .74; 0, .07, .01];
  b = [33; 45; 3];
  
 % Solve 
  x = A\b;
  
end
  
%% Discussion
% The units for x1 should be grams of Nonfat milk, the units for x2 should
% be grams of soy flour, and the units for x3 should be grams of whey
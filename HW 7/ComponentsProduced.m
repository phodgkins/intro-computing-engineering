function c = ComponentsProduced(alumKg,plasKg,rubbKg)
% This function computes the amount of items of each component that can be
% produced when given a certain amount of aluminum, plastic, and rubber

% Setup matrices
 A = [15, 17, 19; 0.25, 0.33, 0.42; 1.0, 1.2, 1.6];
 b = [(alumKg*1000); (plasKg*1000); (rubbKg*1000)];
 
% Solve 
 c = A\b;
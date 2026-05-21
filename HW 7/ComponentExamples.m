% ComponentExamples.m
 % Calculates the components produced when given different amounts of
 % aluminum, plastic, and rubber
 
%% Code 
 firstExample = ComponentsProduced(2.12, 0.043, 0.164)

 secondExample = ComponentsProduced(2.12, 0.05, 0.164)

%% Discussion
 % The results are not entirely reasonable. The amount of the first
 % component produced seems accurate; however, the negative amount produced
 % for the second component and the extremely high amount of the third
 % component produced does not seem reasonable. A constraint that the
 % problem might benefit from is the constraint that none of the output
 % values may be negative. 
function vMatrix = PrettyPicture(a,b,c,k)
% this function fills the matrix vMatrix with the calculated values of 
% the function V


vMatrix = zeros([101 81]);

x = linspace(-10, 10, 101);
y = linspace(-8, 8, 81);


for i = 1:101
  for j = 1:81
     vMatrix(i,j) = sin(a + k*(sqrt(3)*y(j) + x(i))/2) + ...
                    sin(b + k*(sqrt(3)*y(j) - x(i))/2) + cos(c + k*x(i));
  end
end


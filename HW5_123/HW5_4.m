%% 4g
r1 = [3, -1, -1, 0, 0, -1];
r2 = [-1, 4, -1, -1, 0, -1];
r3 = [-1, -1, 3, 0, 0, -1];
r4 = [0, -1, 0, 2, -1, -1];
r5 = [0, 0, 0, -1, 1, 0];
r6 = [-1, -1, -1, 0, 0, 3];

L = [r1;r2;r3;r4;r5;r6];

[eigvecs,eigvals] = eig(L);

second_eigvec = eigvecs(:,2);

rayleigh = transpose(second_eigvec)*L*second_eigvec;

[C,I] = min(transpose(second_eigvec)*L*second_eigvec);

second_value_avg = mean(second_eigvec);

% mapping f back to -1 and 1
mapped_f = second_eigvec - second_value_avg;

first_partition = [0];
second_partition = [0];

for i = 1:6
    if (mapped_f(i) < 0)
        second_partition(end+1) = i;
    else
        first_partition(end+1) = i;
    end
end

first_partition = first_partition(2:end);
second_partition = second_partition(2:end);


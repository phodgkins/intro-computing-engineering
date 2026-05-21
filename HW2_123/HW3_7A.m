%% 7a
function principal_components = myPCA(A)
    A_norm = normalize(A);
    [n, m] = size(A);
    covariance_A = (1/n)*(transpose(A_norm)*A_norm);
    [V, D] = eig(covariance_A);
    principal_components = V;
    return;
end
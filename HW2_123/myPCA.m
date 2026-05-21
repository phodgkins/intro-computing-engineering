%% 7a
function [principal_components, eigvals] = myPCA(A)
    A_norm = normalize(A,'center');
    [n, m] = size(A);
    covariance_A = (1/n)*(transpose(A_norm)*A_norm);
    [V, D] = eig(covariance_A);
    principal_components = V;
    eigvals = eig(covariance_A)
    return;
end
function dp = NormalizedDotProduct(v1,v2)
% This function normalizes the vectors v1 and v2 by performing the dot
% product calculation without the built in dot command

% check for equal vector length

if (length(v1) ~= length(v2))
    dp = NaN;
    return
else
    % columnizes the vectors
    v1 = v1(:);
    v2 = v2(:);
    
    %normalizes
    v1Normalized = norm(v1);
    v2Normalized = norm(v2);
    
    v1 = v1./v1Normalized;
    v2 = v2./v2Normalized;
    
    dp = dot(v1,v2);
    
end
end

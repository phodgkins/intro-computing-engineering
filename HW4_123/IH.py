'''-------------------------------------------------------------------------
% This script implements the iterative hard thresholding algorithm
% Input: Measurement matrix A of size m by n
%      : Measurments b of size m by 1
%      : k is the desired sparsity level of the underlying vector/signal
% Output: y =  The k-sparse vector solution to Ax=b
% Abiy Tasissa, 11/3/2021
-------------------------------------------------------------------------'''
import numpy as np
def IH(A,b,k):
    "length of signal"
    sz = np.shape(A)
    n = sz[1]
    " IH algorithm "
    " Initialization "
    y = np.zeros((n,1))
    for i  in range(10):
        y =  y  - np.matmul(np.transpose(A),np.matmul(A,y)-b);
        idx = np.argsort(-np.absolute(y),axis=0)
        z= np.zeros((n,1))
        z[idx[0:k]] =y[idx[0:k]]
        y = z
    return y

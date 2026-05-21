function matrixC = HomemadeMatrixMult(matrixA,matrixB)
% This function multiplies two matrices together using for loops

dimsA = size(matrixA);

dimsB = size(matrixB);

if (dimsA(2) ~= dimsB(1))
    matrixC = NaN;
    return
end

if (dimsA(2) >= dimsB(1))
 matrixC = zeros(dimsA(2), dimsB(1));
  for i = 1:dimsA(2)
    for j = 1:dimsB(1)
        matrixC(i, j) = (matrixA(i, :) * matrixB(:, j));
    end
  end
else
 matrixC = zeros(dimsA(1), dimsB(2));
   for i = 1:dimsA(2)
    for j = 1:dimsB(1)
        matrixC(i, j) = (matrixA(i, :) * matrixB(:, j));
    end
   end
end
end


    

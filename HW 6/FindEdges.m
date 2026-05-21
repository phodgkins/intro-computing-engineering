function [edgeMap,magGradient] = FindEdges(imgIn,thresh)
% This function reads in an image and then uses the first derivative
% differences to determine whether or not the edge of an object is in the
% picture

converted = rgb2gray(imgIn);
% The rgb2gray function uses the equation 0.2989 * R + 0.5870 * G + 0.1140
% * B

converted = double(converted);

[derivX, derivY] = gradient(converted);

magGrad = sqrt((derivX).^2+(derivY).^2);
magGrad = double(magGrad);

edgeMap = magGrad > thresh;

end
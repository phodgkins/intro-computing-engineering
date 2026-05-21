% ChessEdge.m
% reads in an image and then plots the output of the FindEdges function

readImg = imread('chess.jpg');

thresh = 60;

chessImg = FindEdges(readImg, thresh);

imagesc(chessImg);

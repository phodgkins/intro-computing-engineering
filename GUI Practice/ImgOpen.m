% ImgOpen.m

[imageFile, path] = uigetfile('*.jpg');

fprintf("\n Filename: %s \n Path %s \n", imageFile, path);

fullName = fullfile(path, imageFile);

fprintf("\n Full Name: %s\n", fullName);

A = imread(fullName);

imagesc(A);


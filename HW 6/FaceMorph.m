% FaceMorph.m
% Uses the ImageCombo function to morph two faces together

thing1 = imread('thing1.jpg');
thing2 = imread('thing2.jpg');

for i = 0:100
    imgOut = ImageCombo(thing1, thing2, 1);
    imshow(imgOut)
    pause(.01)
end

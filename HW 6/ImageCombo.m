function imgOut = ImageCombo(img1,img2,alphaPercent)
% This function uses logical variables to combine two images together

% Type Conversion
img1 = double(img1);
img2 = double(img2);

if (alphaPercent < 0)
    alphaPercent = 0;
elseif (alphaPercent > 100)
    alphaPercent = 100;
end

imgOut = (alphaPercent/100) * img1 + (1-(alphaPercent/100)) * img2;

% Converts back to original type
imgOut = uint8(imgOut);

end

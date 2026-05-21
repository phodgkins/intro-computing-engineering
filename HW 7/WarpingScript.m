% WarpingScript.m

load ('catPic.mat')

% Sets example matrices
 Rotation = [cosd(45), -sind(45); sind(45), cosd(45)];
 Scaling = [1.5 ,0; 0, 1.5];
 Shearing = [2, 3; 3, 2];
 
% rotates using PolygonWarper
 [polyRote, aOut1, aIn1, detRote] = PolygonWarper(posStart, Rotation);
 [polyScale, aOut2, aIn2, detScale] = PolygonWarper(posStart, Scaling);
 [polyShear, aOut3, aIn3, detShear] = PolygonWarper(posStart, Shearing);

% Mask each polygon
 originalMask = poly2mask(posStart(:,1), posStart(:,2), 256, 256);
 rotatedMask = poly2mask(polyRote(:,1), polyRote(:,2), 256, 256);
 scaledMask = poly2mask(polyScale(:,1), polyScale(:,2), 256, 256);
 shearedMask = poly2mask(polyShear(:,1), polyShear(:,2), 256, 256);
 
% Calculates Ratio
 ratioRotated = aOut1 / aIn1;
 ratioScaled = aOut2 / aIn2;
 ratioSheared = aOut3 / aIn3;
 
% Plots the four images
 subplot(2,2,1);
 imagesc(originalMask)
 title("Original Image")
 
 subplot(2,2,2);
 imagesc(rotatedMask)
 title("Rotated Image")
 
 subplot(2,2,3);
 imagesc(scaledMask)
 title("Scaled Image")
 
 subplot(2,2,4)
 imagesc(shearedMask)
 title("Sheared Image")

 
 % Prints the results
  fprintf("Rotation: Determinant is %0.3f, ratio of (new area / old area) is %0.3f \n", ...
         detRote, ratioRotated)
  fprintf("Scaling: Determinant is %0.3f, ratio of (new area / old area) is %0.3f \n", ...
         detScale, ratioScaled)
  fprintf("Shearing: Determinant is %0.3f, ratio of (new area / old area) is %0.3f \n", ...
         detShear, ratioSheared)
     
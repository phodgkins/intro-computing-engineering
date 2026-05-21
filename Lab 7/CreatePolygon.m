% first :
 R = rand(10);
 imagesc(R)
 colorbar
 caxis([0 2])
 
%% set up a polygon and get the vertices
imageSize=256; % say we want 256x256 image
figure, % set up a blank figure
xlim([1 imageSize])
ylim([1 imageSize])
h = impoly;  %this lets you click to set up a polygon
posStarting = getPosition(h);  % pulls out the vertices - look at the values

% second: save the polygon you drew in a file
 save posStarting % save *only* PosStarting

% third: turn the list of (x,y) vertices into a matrix you can plot
copyVals = posStarting; % make a copy of your starting point so you can play with it
BW=poly2mask(copyVals(:,1),copyVals(:,2),imageSize,imageSize);

% now plot this using imagesc...
 imagesc(BW)
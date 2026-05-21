% code for part 3

load posStarting

M = [cosd(10), -sind(10); sind(10), cosd(10)]; % ADD CODE HERE to set up 2x2  matrix 

thisPos = posStarting;
figure(100) % this will open figure number 100.  Sometimes, it's helpful to 
% specify the figure number so that you know where to look!
for k = 1:40	% this will rotate 40 times, which you can change
	
	% convert the current values to an image
	BW=poly2mask(thisPos(:,1),thisPos(:,2),imageSize,imageSize);
	
	% ADD CODE HERE to:
	% a) plot the image BW
     imagesc(BW)
    % b) add a colorbar,
     colorbar
    % c) change the colormap
     colormap('hot')
	% and d) pause by a fixed number of seconds
     pause(1)

	% subtract off midpoint - so middle of image is (0,0)
	% (you can try commenting out this and the matching code below)
	%imageCen = [0; 0];  % fill in 
	%thisPos(:,1) = thisPos(:,1) - imageCen;
	%thisPos(:,2) = thisPos(:,2) - imageCen;	
	
	% ADD CODE HERE to multiply the shifted 'thisPos' by M, and assign the
	% output back to 'thisPos' so it overwrites the old value.
     thisPos = thisPos * M;
     
	% and, add midpoint back for plotting
	% (you can try commenting out this and the matching code above, to see what happens)
	%thisPos(:,1) = thisPos(:,1) + imageCen;
	%thisPos(:,2) = thisPos(:,2) + imageCen;
  
end
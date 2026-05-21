
% script that `launches' a Pong ball for a few time steps, and plots the
% ball with a short pause between positions

% set up plotting constants we'll need below
plotLimitsX = [-5 5];
plotLimitsY = [-3 3];

% set up starting position and speed, and pick random direction
x = 0; % always start in middle of court at (0,0)
y = 0;
speed = 1;  % fixed speed; arbitrary units
% get random direction:
%    - rand(1) gives a random # between 0 and 1.
% .  - multiplying this by 360 gives a random direction, 0-360 degrees
directionDeg = 360*rand(1); 

% compute x and y velocities
vx = speed * cos(directionDeg * pi/180);  % cos needs radians, so convert..
vy = speed * sin(directionDeg * pi/180);  % cos needs radians, so convert..

% set the time step
dt = 0.1;
% now, plot for a few times.  A few notes:
%  - each time we plot, we'll reset plot limits
% time 0
figure
% take a step, then plot
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

% next time step
x = x + vx * dt; % old x + (x speed * time interval)
y = y + vy * dt;
plot(x,y,'o')
axis equal % makes steps in x and y be same size on plot; fixes aspect ratio
xlim(plotLimitsX) % set plot limits
ylim(plotLimitsY)
drawnow % forces update of plot

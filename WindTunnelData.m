%% Creating Vectors

% Creates vectors for existing data
velocityVector = [10:10:80];
data = [25 70 380 550 610 1220 830 1450];

% Creates vectors for predicted data
velocity0to100 = linspace(0, 100, 100);
model = 0.271 .* (velocity0to100).^1.91;

%% Creating the Plot

% Creates the two data sets
plot(velocityVector, data, 'ro')

hold on

plot(velocity0to100, model, '--')

% Labels axes, title, and adds legend
xlabel('Velocity, m/s')
ylabel('Force, N')

legend ('data', 'model')

title('Wind tunnel data vs model')

grid on



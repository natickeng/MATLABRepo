% This script generates the 2D non-linear "circle-in-a-circle" dataset
% for Project 4 (The First Neural Network).
%
% This data is NOT linearly separable and is designed to make our
% "shallow" Project 2/3 models fail.
%
% Run this file once to:
% 1. Create 'geothermal_anomaly_data.mat'.
% 2. Create a plot showing the data AND the failed linear boundary.
%
% --- This file was created with assistance from Gemini. ---

fprintf('Generating Project 4 (Non-Linear) data...\n');

%% 1. Define parameters for the two classes
num_samples_per_class = 150;
num_samples_total = num_samples_per_class * 2;

% We will use polar coordinates (radius 'r' and angle 'theta')
% to create the two classes.

% --- Class 0: Inner Circle ("Safe") ---
% Radius will be from 0 to 4
r_inner = 4 * sqrt(rand(num_samples_per_class, 1)); % sqrt() for uniform density
theta_inner = 2 * pi * rand(num_samples_per_class, 1);
noise_inner = 0.3 * randn(num_samples_per_class, 2);

% Convert from polar (r, theta) to cartesian (x, y)
data_safe = [r_inner .* cos(theta_inner), r_inner .* sin(theta_inner)] + noise_inner;
labels_safe = zeros(num_samples_per_class, 1);

% --- Class 1: Outer Ring ("Hazardous") ---
% Radius will be from 8 to 11
r_outer = 8 + 3 * rand(num_samples_per_class, 1);
theta_outer = 2 * pi * rand(num_samples_per_class, 1);
noise_outer = 0.4 * randn(num_samples_per_class, 2);

% Convert from polar (r, theta) to cartesian (x, y)
data_hazard = [r_outer .* cos(theta_outer), r_outer .* sin(theta_outer)] + noise_outer;
labels_hazard = ones(num_samples_per_class, 1);

%% 2. Combine, Rename, and Save
% all_readings will be our [m x 2] matrix of features
all_readings = [data_safe; data_hazard]; 

% all_labels will be our [m x 1] vector of labels
all_labels = [labels_safe; labels_hazard];

% Rename variables for the project narrative
sensor_readings = all_readings;
terrain_labels = all_labels;

% Save the data to a .mat file
save('geothermal_anomaly_data.mat', 'sensor_readings', 'terrain_labels');
fprintf('Dataset "geothermal_anomaly_data.mat" created.\n');

%% 3. Train the "Old" P2 Model to Show Its Failure
% This section trains our "shallow" logistic regression model
% to find the "best possible straight line," which will fail.
% -----------------------------------------------------------------
fprintf('Training "old" P2 model to show its failure...\n');
num_samples = num_samples_total;

[X_norm, mu, sigma] = normalize(sensor_readings);
X_train = [ones(num_samples, 1), X_norm];
weight_vec = zeros(3, 1); % [b; w1; w2]
learning_rate = 0.05;
num_iterations = 1000;

for iter_num = 1:num_iterations
    linear_output = X_train * weight_vec;
    predictions = sigmoid(linear_output);
    error = predictions - terrain_labels;
    gradient_vector = (1 / num_samples) * (X_train' * error);
    weight_vec = weight_vec - (learning_rate * gradient_vector);
end

fprintf('P2 Model training complete. Plotting the (failed) result...\n');

%% 4. Plot the Data and the Failed Linear Boundary
% This is the "money shot" for your slide.
% -----------------------------------------------------------------
figure;
hold on;

% Plot "Safe" (Class 0)
plot(all_readings(all_labels==0, 1), all_readings(all_labels==0, 2), ...
     'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (0)');
     
% Plot "Hazardous" (Class 1)
plot(all_readings(all_labels==1, 1), all_readings(all_labels==1, 2), ...
     'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (1)');

% --- Plot the Failed Linear Decision Boundary ---
% We will create a grid and use contour() to plot the Z=0 line
% defined by: b + w1*x1_norm + w2*x2_norm = 0

% Create a grid
grid_points_x = linspace(min(all_readings(:,1))-2, max(all_readings(:,1))+2, 100);
grid_points_y = linspace(min(all_readings(:,2))-2, max(all_readings(:,2))+2, 100);
[grid_x, grid_y] = meshgrid(grid_points_x, grid_points_y);

% Normalize the grid points
grid_x_norm = (grid_x - mu(1)) / sigma(1);
grid_y_norm = (grid_y - mu(2)) / sigma(2);

% Calculate the 'linear_output' (the Z-value) for every point on the grid
linear_plane = weight_vec(1) + (weight_vec(2) * grid_x_norm) + (weight_vec(3) * grid_y_norm);

% Plot the contour line where the plane's height is exactly 0
%contour(grid_x, grid_y, linear_plane, [0 0], ...
%        'k-', 'LineWidth', 3, 'DisplayName', 'Failed Linear Boundary (P2 Model)');

% --- Formatting ---
title('Project 4: The "Unwinnable" Non-Linear Dataset');
xlabel('Sensor 1: Ground Density');
ylabel('Sensor 2: Terrain Vibration');
legend('Location', 'best');
grid on;
axis equal; % Make the plot square so the circles look like circles
hold off;

fprintf('Plot complete.\n');


% We need the helper function 'sigmoid.m' for this script to run
function sigmoid_output = sigmoid(linear_input)
    sigmoid_output = 1 ./ (1 + exp(-linear_input));
end
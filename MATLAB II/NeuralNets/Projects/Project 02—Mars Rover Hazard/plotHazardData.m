% This script loads the Project 2 dataset, trains the
% Logistic Regression model, and then visualizes the
% resulting 3D plane and 3D sigmoid probability surface.
%
% Make sure 'rover_hazard_data.mat' is in the same folder.
%
% --- This file was created with assistance from Gemini. ---

%% 1. Load Data
fprintf('Loading rover_hazard_data.mat...\n');
load('rover_hazard_data.mat');
num_samples = length(terrain_labels);

% `sensor_readings` is [num_samples x 2]
% `terrain_labels` is [num_samples x 1]

%% 2. Train the Model (Adapted from P2.3 Solution)
% We need a trained 'weight_vec' to plot the plane.
% This section runs the training "silently" to get the final weights.
% -----------------------------------------------------------------

% Task 1: Normalize Features
[X_norm, mu, sigma] = normalize(sensor_readings);

% Add intercept term
X_train = [ones(num_samples, 1), X_norm];

% Set Hyperparameters
learning_rate = 0.05;
num_iterations = 1000;
weight_vec = zeros(3, 1); % [b; w1; w2]

% Task 3: Run Gradient Descent
for iter_num = 1:num_iterations
    % A) Calculate predictions
    linear_output = X_train * weight_vec;
    predictions = sigmoid(linear_output);
    
    % B) Calculate error
    error = predictions - terrain_labels;
    
    % C) Calculate gradient
    gradient_vector = (1 / num_samples) * (X_train' * error);
    
    % D) Update weights
    weight_vec = weight_vec - (learning_rate * gradient_vector);
end

fprintf('Model training complete.\n');
fprintf('Final weight_vec (b, w1, w2):\n');
disp(weight_vec);


%% 3. Plot the 2D Data (The Original Plot)
% This shows the data the model was trained on.
% -----------------------------------------------------------------
fprintf('Plotting 2D data...\n');
figure;
hold on;

safe_mask = (terrain_labels == 0);
hazardous_mask = (terrain_labels == 1);
safe_data = sensor_readings(safe_mask, :);
hazardous_data = sensor_readings(hazardous_mask, :);

plot(safe_data(:, 1), safe_data(:, 2), 'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (0)');
plot(hazardous_data(:, 1), hazardous_data(:, 2), 'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (1)');

title('Project 2: Geologist Sensor Data (2D)');
xlabel('Sensor 1: Ground Density');
ylabel('Sensor 2: Terrain Vibration');
legend;
grid on;
hold off;


%% 4. Plot the 3D Linear Plane (The "Aha!" Moment)
% This visualizes the plane: linear_output = b + w1*density + w2*vibration
% -----------------------------------------------------------------
fprintf('Plotting 3D linear plane...\n');
figure;
hold on;

% Create a "grid" of x and y points to plot the surface on
grid_points = linspace(min(sensor_readings(:,1))-2, max(sensor_readings(:,1))+2, 50);
[grid_x, grid_y] = meshgrid(grid_points, grid_points);

% We must normalize our grid points, just like we normalized
% our training data.
grid_x_norm = (grid_x - mu(1)) / sigma(1);
grid_y_norm = (grid_y - mu(2)) / sigma(2);

% Calculate the Z-value (linear_output) for every point on the grid
% using the trained weight_vec.
% Z = b*1 + w1*x_norm + w2*y_norm
linear_plane = weight_vec(1) + (weight_vec(2) * grid_x_norm) + (weight_vec(3) * grid_y_norm);

% Plot the 3D surface
surf(grid_x, grid_y, linear_plane, 'FaceAlpha', 0.5, 'DisplayName', 'Linear Plane (linear\_output)');

% Plot the original data points *under* the plane
% We plot them on the "floor" (at Z = -10, or min(linear_plane))
plot3(safe_data(:, 1), safe_data(:, 2), repmat(min(linear_plane(:))-1, size(safe_data,1), 1), ...
      'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (0) (on floor)');
plot3(hazardous_data(:, 1), hazardous_data(:, 2), repmat(min(linear_plane(:))-1, size(hazardous_data,1), 1), ...
      'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (1) (on floor)');

title('Project 2: The 3D Linear Plane');
xlabel('Sensor 1: Ground Density');
ylabel('Sensor 2: Terrain Vibration');
zlabel('Z-Axis (linear\_output)');
legend;
grid on;
view(3); % Set to 3D view
hold off;


%% 5. Plot the 3D "Sigmoid Plane" (The Probability Surface)
% This shows the linear plane "squashed" between 0 and 1.
% -----------------------------------------------------------------
fprintf('Plotting 3D sigmoid surface...\n');
figure;
hold on;

% Take the linear_plane from Section 4 and "squash" it
sigmoid_plane = sigmoid(linear_plane);

% Plot the 3D surface. It will be an S-shape locked between 0 and 1.
surf(grid_x, grid_y, sigmoid_plane, 'FaceAlpha', 0.5, 'DisplayName', 'Sigmoid Plane (Probability)');

% Plot the original data points at their *actual* Z-height (0 or 1)
plot3(safe_data(:, 1), safe_data(:, 2), zeros(size(safe_data,1), 1), ...
      'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (Actual Label 0)');
plot3(hazardous_data(:, 1), hazardous_data(:, 2), ones(size(hazardous_data,1), 1), ...
      'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (Actual Label 1)');

title('Project 2: The 3D Probability Surface');
xlabel('Sensor 1: Ground Density');
ylabel('Sensor 2: Terrain Vibration');
zlabel('Z-Axis (Probability)');
legend;
grid on;
zlim([-0.2, 1.2]); % Lock Z-axis between 0 and 1
view(3); % Set to 3D view
hold off;

fprintf('All plots complete.\n');

% We need the helper function 'sigmoid.m' for this script to run
function sigmoid_output = sigmoid(linear_input)
    sigmoid_output = 1 ./ (1 + exp(-linear_input));
end
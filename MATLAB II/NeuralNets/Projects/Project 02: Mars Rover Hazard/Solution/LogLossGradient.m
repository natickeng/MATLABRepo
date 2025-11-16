% This script visualizes a 3D "slice" of the Log Loss Cost Landscape
% for Project 2 (Binary Classification).
%
% Since the Project 2 model has 3 parameters (b, w1, w2), we cannot
% plot the full 4D cost landscape. Instead, this script:
% 1. Trains the model to find the optimal (b, w1, w2).
% 2. Fixes the 'b' (bias) parameter at its optimal value.
% 3. Plots the 3D cost landscape showing how Log Loss changes
%    as 'w1' and 'w2' vary, with 'b' held constant.
%
% This demonstrates that Log Loss also has a convex "bowl" shape.
%
% Make sure 'rover_hazard_data.mat' is in the same folder.
%
% --- This file was created with assistance from Gemini. ---

fprintf('Calculating 3D Log Loss Cost Landscape Slice for Project 2...\n');

%% 1. Load and Prepare Data (from Project 2)
% -----------------------------------------------------------------
load('rover_hazard_data.mat');
num_samples = length(terrain_labels);

% Normalize the features (from P2, Task 1)
[X_norm, mu, sigma] = normalize(sensor_readings);

% Add intercept term (the "ones" column)
X_train_raw = [ones(num_samples, 1), X_norm]; % Use 'raw' X_train for cost calc

%% 2. Train the Model to Find Optimal Parameters (P2.3 solution)
% We need the optimal 'b' to fix it for our slice plot.
% -----------------------------------------------------------------
fprintf('Training model to find optimal parameters...\n');
learning_rate_opt = 0.05;
num_iterations_opt = 2000; % More iterations for better optimum
weight_vec_opt = zeros(3, 1); % [b_opt; w1_opt; w2_opt]

cost_history_opt = zeros(num_iterations_opt, 1); % To store cost

for iter_num = 1:num_iterations_opt
    % Calculate predictions
    linear_output = X_train_raw * weight_vec_opt;
    predictions = sigmoid(linear_output);
    
    % Calculate error
    error = predictions - terrain_labels;
    
    % Calculate gradient
    gradient_vector = (1 / num_samples) * (X_train_raw' * error);
    
    % Update weights
    weight_vec_opt = weight_vec_opt - (learning_rate_opt * gradient_vector);
    
    % Calculate and store cost
    log_cost = -terrain_labels .* log(predictions) - (1 - terrain_labels) .* log(1 - predictions);
    cost_history_opt(iter_num) = (1 / num_samples) * sum(log_cost);
end

optimal_b = weight_vec_opt(1);
optimal_w1 = weight_vec_opt(2);
optimal_w2 = weight_vec_opt(3);

fprintf('Optimal parameters found: b=%.4f, w1=%.4f, w2=%.4f\n', optimal_b, optimal_w1, optimal_w2);
fprintf('This optimal b (%.4f) will be fixed for the 3D plot.\n', optimal_b);


%% 3. Define the Grid for w1 and w2 (with b fixed)
% We will vary w1 and w2 around their optimal values.
% -----------------------------------------------------------------
w1_range = linspace(optimal_w1 - 10, optimal_w1 + 10, 50);
w2_range = linspace(optimal_w2 - 10, optimal_w2 + 10, 50);

% Create a 2D grid of all possible (w1, w2) combinations
[w1_grid, w2_grid] = meshgrid(w1_range, w2_range);

% Initialize a grid to store the cost (Z-axis) for each point
cost_grid_slice = zeros(size(w1_grid));

%% 4. Calculate Log Loss Cost for Every Point on the Grid Slice
% -----------------------------------------------------------------
for w1_idx = 1:length(w1_range)
    for w2_idx = 1:length(w2_range)
        
        current_w1 = w1_grid(w1_idx, w2_idx);
        current_w2 = w2_grid(w1_idx, w2_idx);
        
        % Construct the weight vector for this grid point,
        % keeping 'b' fixed at its optimal value.
        current_weight_vec = [optimal_b; current_w1; current_w2]; % [3x1]
        
        % 1. Calculate predictions for all samples
        linear_output = X_train_raw * current_weight_vec;
        predictions = sigmoid(linear_output);
        
        % Handle log(0) and log(1) issues
        predictions(predictions == 0) = 1e-10; % Replace 0 with a very small number
        predictions(predictions == 1) = 1 - 1e-10; % Replace 1 with a number close to 1
        
        % 2. Calculate the Log Loss cost for this (b_fixed, w1, w2) point
        log_cost_per_sample = -terrain_labels .* log(predictions) - (1 - terrain_labels) .* log(1 - predictions);
        cost_grid_slice(w1_idx, w2_idx) = (1 / num_samples) * sum(log_cost_per_sample);
        
    end
end

fprintf('Cost slice calculation complete. Plotting 3D surface...\n');

%% 5. Plot the 3D Log Loss "Bowl" Slice
% -----------------------------------------------------------------
figure;
hold on;

surf(w1_grid, w2_grid, cost_grid_slice, 'FaceAlpha', 0.8, 'EdgeColor', 'none');

% Add labels and a title
title(sprintf('Project 2: Log Loss Cost Landscape Slice (Bias b fixed at %.2f)', optimal_b));
xlabel('Parameter `w1` (Weight for Density)');
ylabel('Parameter `w2` (Weight for Vibration)');
zlabel('Log Loss Cost');
grid on;
view(3); % Set to 3D view
colorbar; % Adds a color legend for the Z-axis (height)

% Plot a red star at the optimal (w1, w2)
plot3(optimal_w1, optimal_w2, cost_history_opt(end), 'r*', 'MarkerSize', 20, 'LineWidth', 3, ...
      'DisplayName', 'Global Minimum (Optimal w1, w2)');

legend('Location', 'best');
hold off;

fprintf('Plot complete.\n');

% Helper function (sigmoid) - Ensure this is defined
function sigmoid_output = sigmoid(linear_input)
    sigmoid_output = 1 ./ (1 + exp(-linear_input));
end
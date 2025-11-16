% This script visualizes a 3D "slice" of the MSE (Mean Squared Error)
% Cost Landscape for the Project 2 (Logistic Regression) model.
%
% This demonstrates WHY MSE IS NOT VIABLE for this problem.
% The resulting plot will be "non-convex" (wavy, with local minima)
% instead of a smooth "bowl."
%
% Make sure 'rover_hazard_data.mat' is in the same folder.
%
% --- This file was created with assistance from Gemini. ---

fprintf('Calculating 3D MSE Cost Landscape Slice for Project 2...\n');

%% 1. Load and Prepare Data (from Project 2)
% -----------------------------------------------------------------
load('rover_hazard_data.mat');
num_samples = length(terrain_labels);

% Normalize the features (from P2, Task 1)
[X_norm, mu, sigma] = normalize(sensor_readings);

% Add intercept term (the "ones" column)
X_train_raw = [ones(num_samples, 1), X_norm]; % Use 'raw' X_train for cost calc

%% 2. Train the Model (using LOG LOSS) to Find the "True" Solution
% We still need the *correct* optimal (b, w1, w2) to center
% our "slice" plot. We find this using the P2.3 solution.
% -----------------------------------------------------------------
fprintf('Training model (with Log Loss) to find optimal parameters...\n');
learning_rate_opt = 0.05;
num_iterations_opt = 2000;
weight_vec_opt = zeros(3, 1); % [b_opt; w1_opt; w2_opt]

for iter_num = 1:num_iterations_opt
    linear_output = X_train_raw * weight_vec_opt;
    predictions = sigmoid(linear_output);
    error = predictions - terrain_labels;
    gradient_vector = (1 / num_samples) * (X_train_raw' * error);
    weight_vec_opt = weight_vec_opt - (learning_rate_opt * gradient_vector);
end

optimal_b = weight_vec_opt(1);
optimal_w1 = weight_vec_opt(2);
optimal_w2 = weight_vec_opt(3);

fprintf('Optimal Log Loss parameters found: b=%.4f, w1=%.4f, w2=%.4f\n', optimal_b, optimal_w1, optimal_w2);
fprintf('This optimal b (%.4f) will be fixed for the 3D plot.\n', optimal_b);


%% 3. Define the Grid for w1 and w2 (with b fixed)
% We will vary w1 and w2 around their optimal values.
% -----------------------------------------------------------------
w1_range = linspace(optimal_w1 - 10, optimal_w1 + 10, 50);
w2_range = linspace(optimal_w2 - 10, optimal_w2 + 10, 50);

[w1_grid, w2_grid] = meshgrid(w1_range, w2_range);
cost_grid_slice = zeros(size(w1_grid));

%% 4. Calculate *MSE* Cost for Every Point on the Grid Slice
% This is the key difference. We are now using the MSE formula
% on the sigmoid 'predictions'.
% -----------------------------------------------------------------
for w1_idx = 1:length(w1_range)
    for w2_idx = 1:length(w2_range)
        
        current_w1 = w1_grid(w1_idx, w2_idx);
        current_w2 = w2_grid(w1_idx, w2_idx);
        
        % Construct the weight vector, keeping 'b' fixed
        current_weight_vec = [optimal_b; current_w1; current_w2]; % [3x1]
        
        % 1. Calculate predictions (still using sigmoid)
        linear_output = X_train_raw * current_weight_vec;
        predictions = sigmoid(linear_output);
        
        % 2. Calculate the *error*
        error = predictions - terrain_labels;
        
        % 3. Calculate the *MSE* cost for this (b_fixed, w1, w2) point
        %    This is the P1 cost function!
        mse_cost = (1 / (2*num_samples)) * sum(error .^ 2);
        
        cost_grid_slice(w1_idx, w2_idx) = mse_cost;
    end
end

fprintf('MSE cost slice calculation complete. Plotting 3D surface...\n');

%% 5. Plot the 3D MSE "Non-Viable" Landscape
% -----------------------------------------------------------------
figure;
hold on;

surf(w1_grid, w2_grid, cost_grid_slice, 'FaceAlpha', 0.8, 'EdgeColor', 'none');

% Add labels and a title
title(sprintf('Project 2: MSE Cost Landscape (Non-Viable / Non-Convex) (Bias b fixed at %.2f)', optimal_b));
xlabel('Parameter `w1` (Weight for Density)');
ylabel('Parameter `w2` (Weight for Vibration)');
zlabel('MSE Cost (Total "Wrongness")');
grid on;
view(3); % Set to 3D view
colorbar;

% Plot a red star at the "true" Log Loss solution
% First, find the MSE cost *at* the Log Loss solution
final_linear_output = X_train_raw * weight_vec_opt;
final_predictions = sigmoid(final_linear_output);
final_error = final_predictions - terrain_labels;
mse_cost_at_solution = (1 / (2*num_samples)) * sum(final_error .^ 2);

plot3(optimal_w1, optimal_w2, mse_cost_at_solution, 'r*', 'MarkerSize', 20, 'LineWidth', 3, ...
      'DisplayName', 'True Solution (from Log Loss)');

legend('Location', 'best');
hold off;

fprintf('Plot complete. Note the wavy, non-convex shape!\n');

% Helper function (sigmoid) - Ensure this is defined
function sigmoid_output = sigmoid(linear_input)
    sigmoid_output = 1 ./ (1 + exp(-linear_input));
end
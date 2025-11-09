% v13
% This is the Reference Solution for Project 1.
% Single-character variables 'm', 'X', 'y' have been replaced
% with 'num_samples', 'distances', and 'power_readings' for clarity.

% --- This file was created with assistance from Gemini. ---

%% 1. LOAD AND VISUALIZE DATA
% We load a fixed, non-random dataset for deterministic testing.
load('rover_power_data.mat');
% Rename variables for clarity
distances = X;
power_readings = y;
num_samples = length(power_readings); % Number of training examples

%% 2. NORMALIZE FEATURES (Task 1)
% This section is for Task 1.

% --- Option 1: The "MATLAB Way" (Recommended) ---
[X_norm, mu, sigma] = normalize(distances);

% --- Option 2: "From Scratch" ---
% mu = mean(distances);
% sigma = std(distances);
% X_norm = (distances - mu) / sigma;

% Add a column of ones to X (the intercept term)
X_train = [ones(num_samples, 1), X_norm];

%% 3. SET HYPERPARAMETERS
learning_rate = 0.03;
num_iterations = 1000;
int_slope_vec = zeros(2, 1); % 'int_slope_vec' now holds both [b; w]

%% 4. TASK 2: CALCULATE INITIAL COST
% This section is for Task 2.
% We calculate the cost *before* the loop starts, when weights are zero.
% This isolates the cost function for testing.

predictions = X_train * int_slope_vec;
error = predictions - power_readings;
first_cost = (1 / (2*num_samples)) * sum(error .^ 2);


%% 5. TASK 3: RUN GRADIENT DESCENT
% This section is for Task 3.
% We will store the cost J at each iteration to plot it later
cost_history = zeros(num_iterations, 1);

for iter = 1:num_iterations

    % --- BEGIN SOLUTION (Task 3) ---
    
    % A) Make predictions and calculate error
    predictions = X_train * int_slope_vec;
    error = predictions - power_readings;

    % B) Calculate the cost (how wrong we are)
    %    This is the code for the "compute_cost" task
    cost_history(iter) = (1 / (2*num_samples)) * sum(error .^ 2);
    
    % C) Calculate the gradient (which way is "downhill")
    %    This is the code for the "compute_gradient" task
    gradient_vector = (1 / num_samples) * (X_train' * error);
    
    % D) Update the weights (take one step downhill)
    int_slope_vec = int_slope_vec - (learning_rate * gradient_vector);
    
    % --- END SOLUTION (Task 3) ---

end

%% 6. VISUALIZE RESULTS (for student reference)
% We need to "un-normalize" the weights to get the real-world answer
final_w = int_slope_vec(2) / sigma;
final_b = int_slope_vec(1) - (int_slope_vec(2) * mu / sigma);

% (Plotting code is locked)
fprintf('Gradient Descent complete.\n');
fprintf('Discovered w (slope): %f\n', final_w);
fprintf('Discovered b (intercept): %f\n', final_b);

% Plot the cost history
figure(1);
plot(1:num_iterations, cost_history, '-b', 'LineWidth', 2);
title('Cost (J) over Iterations');
xlabel('Number of Iterations');
ylabel('Cost (J)');
grid on;

% Plot the final line of best fit
figure(2);
plot(distances, power_readings, 'rx', 'MarkerSize', 10); % Plot the raw data
hold on;
plot(distances, (final_w * distances) + final_b, '-b', 'LineWidth', 2); % Plot the fitted line
title('Linear Regression Fit');
xlabel('Distance (km)');
ylabel('Power (Wh)');
legend('Training Data', 'Line of Best Fit', 'Location', 'southeast');
hold off;
% -------------------------------------------------------------------------
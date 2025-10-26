% =========================================================================
% PROJECT 1: THE "LEARNING ENGINE" (REFERENCE SOLUTION)
% Document Version: v05
%
% This is the correct, completed solution for Project 1.
% =========================================================================
%
% --- This file was created with assistance from Gemini. ---

% clc;
% clear;
close all;

%% 1. LOAD AND VISUALIZE DATA (Locked)
fprintf('Loading data...\n');
% This script loads a FIXED dataset for deterministic grading
load('rover_power_data.mat');

m = length(y); % number of training examples

% Plot the raw data
figure;
plot(X, y, 'rx', 'MarkerSize', 10);
title('Raw Data');
xlabel('Distance (km)');
ylabel('Power (Wh)');
drawnow;

%% 2. NORMALIZE FEATURES
% This is a critical step to make gradient descent work well.

% --- BEGIN SOLUTION (Task 1) ---
mu = mean(X);
sigma = std(X);
X_norm = (X - mu) / sigma;
% --- END SOLUTION (Task 1) ---

% Add a column of ones to X (the intercept term 'b')
X_train = [ones(m, 1), X_norm];

%% 3. SET HYPERPARAMETERS (Locked)
learning_rate = 0.01;
num_iterations = 1000;
w_vector = zeros(2, 1); % [b; w]

%% 4. RUN GRADIENT DESCENT (Locked)
fprintf('Running Gradient Descent...\n');
cost_history = zeros(num_iterations, 1);

for iter = 1:num_iterations
    
    % A) Make predictions using the current weights
    predictions = X_train * w_vector;
    
    % --- BEGIN SOLUTION (Task 2: Cost) ---
    % B) Calculate the cost (how wrong we are)
    % HINT: The formula is J = (1 / (2*m)) * sum( (predictions - y).^2 )
    % HINT: You can use mse() and adapt it: mse(predictions, y) / 2
    cost_history(iter) = (1 / (2*m)) * sum((predictions - y).^2);
    % --- END SOLUTION (Task 2: Cost) ---
    
    
    % --- BEGIN SOLUTION (Task 3: Gradient) ---
    % C) Calculate the gradient (which way is "downhill")
    % HINT: The formula is grad = (1 / m) * X_train' * (predictions - y)
    gradient_vector = (1 / m) * X_train' * (predictions - y);
    % --- END SOLUTION (Task 3: Gradient) ---
    

    % D) Update the weights (take one step downhill)
    w_vector = w_vector - (learning_rate * gradient_vector);
end

fprintf('Gradient Descent complete.\n');

%% 5. VISUALIZE RESULTS (Locked)
% Plot the cost history
figure;
plot(1:num_iterations, cost_history, '-b', 'LineWidth', 2);
title('Cost (J) over Iterations');
xlabel('Number of Iterations');
ylabel('Cost (J)');
grid on;

% Plot the final line of best fit
final_w = w_vector(2) / sigma;
final_b = w_vector(1) - (w_vector(2) * mu / sigma);

figure;
plot(X, y, 'rx', 'MarkerSize', 10);
hold on;
plot(X, (final_w * X) + final_b, '-b', 'LineWidth', 2); 
title('Linear Regression Fit');
xlabel('Distance (km)');
ylabel('Power (Wh)');
legend('Training Data', 'Line of Best Fit', 'Location', 'southeast');
hold off;


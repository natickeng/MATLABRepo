% v13
% This is the "Starter Code" for Project 1.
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
%
% B E G I N    E D I T A B L E    R E G I O N    1
%
% TODO: Complete this section.
% You must create three variables: mu, sigma, and X_norm.
%
% HINT: You are normalizing the `distances` variable.
% HINT: You can use the 'normalize()' function, or
% HINT: You can calculate mu = mean(distances) and sigma = std(distances)
%       and then X_norm = (distances - mu) / sigma;

mu = 0;           % Replace this line
sigma = 1;        % Replace this line
X_norm = distances; % Replace this line

%
% E N D    E D I T A B L E    R E G I O N    1
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D IT
% -------------------------------------------------------------------------
% Add a column of ones to X (the intercept term)
X_train = [ones(num_samples, 1), X_norm];
% -------------------------------------------------------------------------


%% 3. SET HYPERPARAMETERS
% (This section is locked)
learning_rate = 0.03;
num_iterations = 1000;
int_slope_vec = zeros(2, 1); % 'int_slope_vec' now holds both [b; w]


%% 4. TASK 2: CALCULATE INITIAL COST
% This section is for Task 2.
%
% B E G I N    E D I T A B L E    R E G I O N    2
%
% TODO: Calculate the cost *before* the loop starts.
% The formula is: J = (1 / (2*num_samples)) * sum( (predictions - power_readings) .^ 2 )
%
% HINT: You must use the initial `int_slope_vec` (all zeros).
% HINT: You can use `mse()` and divide by 2.

predictions = X_train * int_slope_vec; % Initial predictions are all zero
error = predictions - power_readings;
first_cost = 0; % Replace this line with the cost formula

%
% E N D    E D I T A B L E    R E G I O N    2
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D I T
% -------------------------------------------------------------------------
% We will store the cost J at each iteration to plot it later
cost_history = zeros(num_iterations, 1);
% -------------------------------------------------------------------------


%% 5. TASK 3: RUN GRADIENT DESCENT
% This section is for Task 3.
%
% B E G I N    E D I T A B L E    R E G I O N    3
%
% TODO: Complete the `for` loop to make the rover "learn."
% You must implement the three lines of code inside the loop.

for iter = 1:num_iterations
    
    % A) Make predictions and calculate error
    predictions = X_train * int_slope_vec;
    error = predictions - power_readings;

    % B) Calculate the cost (how wrong we are)
    %    This is the code for the "compute_cost" task
    cost_history(iter) = 0; % Replace 0 with your cost formula
    
    % C) Calculate the gradient (which way is "downhill")
    %    This is the code for the "compute_gradient" task
    %    FORMULA: gradient_vector = (1 / num_samples) * (X_train' * error);
    gradient_vector = zeros(2, 1); % Replace zeros() with the gradient formula
    
    % D) Update the weights (take one step downhill)
    int_slope_vec = int_slope_vec; % Replace this line with the update formula
    
end
%
% E N D    E D I T A B L E    R E G I O N    3
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D I T
% -------------------------------------------------------------------------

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
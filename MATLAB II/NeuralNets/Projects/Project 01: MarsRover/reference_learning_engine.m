% v10
% This is the Reference Solution for Project 1.
% It contains the complete, correct code that MATLAB Grader will
% use to generate the 'referenceVariables'.
% It now correctly loads "rover_power_data.mat".

% --- This file was created with assistance from Gemini. ---

%% 1. LOAD AND VISUALIZE DATA
% We load a fixed, non-random dataset for deterministic testing.
load('rover_power_data.mat');
m = length(y); % number of training examples

%% 2. NORMALIZE FEATURES (Task 1)
% This section is for Task 1.

% --- Option 1: The "MATLAB Way" (Recommended) ---
[X_norm, mu, sigma] = normalize(X);

% --- Option 2: "From Scratch" ---
% mu = mean(X);
% sigma = std(X);
% X_norm = (X - mu) / sigma;

% Add a column of ones to X (the intercept term)
X_train = [ones(m, 1), X_norm];

%% 3. SET HYPERPARAMETERS
learning_rate = 0.03;
num_iterations = 1000;
w_vector = zeros(2, 1); % 'w_vector' now holds both [b; w]

%% 4. TASK 2: CALCULATE INITIAL COST
% This section is for Task 2.
% We calculate the cost *before* the loop starts, when weights are zero.
% This isolates the cost function for testing.

predictions = X_train * w_vector;
error = predictions - y;
first_cost = (1 / (2*m)) * sum(error .^ 2);


%% 5. TASK 3: RUN GRADIENT DESCENT
% This section is for Task 3.
% We will store the cost J at each iteration to plot it later
cost_history = zeros(num_iterations, 1);

for iter = 1:num_iterations

    % --- BEGIN SOLUTION (Task 3) ---
    
    % A) Make predictions and calculate error
    predictions = X_train * w_vector;
    error = predictions - y;

    % B) Calculate the cost (how wrong we are)
    %    This is the code for the "compute_cost" task
    cost_history(iter) = (1 / (2*m)) * sum(error .^ 2);
    
    % C) Calculate the gradient (which way is "downhill")
    %    This is the code for the "compute_gradient" task
    gradient_vector = (1 / m) * (X_train' * error);
    
    % D) Update the weights (take one step downhill)
    w_vector = w_vector - (learning_rate * gradient_vector);
    
    % --- END SOLUTION (Task 3) ---

end

%% 6. VISUALIZE RESULTS (for student reference)
% We need to "un-normalize" the weights to get the real-world answer
final_w = w_vector(2) / sigma;
final_b = w_vector(1) - (w_vector(2) * mu / sigma);


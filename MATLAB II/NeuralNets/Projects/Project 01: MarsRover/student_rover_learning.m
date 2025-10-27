% v10
% This is the "Starter Code" for Project 1.
% Students will fill in the editable regions to complete the assignment.

% --- This file was created with assistance from Gemini. ---

%% 1. LOAD AND VISUALIZE DATA
% We load a fixed, non-random dataset for deterministic testing.
load('rover_power_data_fixed.mat');
m = length(y); % number of training examples

%% 2. NORMALIZE FEATURES (Task 1)
% This section is for Task 1.
% You must create the variables: X_norm, mu, and sigma

% BEGIN EDITABLE REGION (Task 1)

% TODO: Calculate the mean (mu) and standard deviation (sigma) of X.
% HINT: You can do this from scratch or use the built-in normalize() function.
% [X_norm, mu, sigma] = ...

% --- Placeholder (remove this) ---
X_norm = X;
mu = 0;
sigma = 1;

% END EDITABLE REGION (Task 1)

% Add a column of ones to X (the intercept term)
X_train = [ones(m, 1), X_norm];

%% 3. SET HYPERPARAMETERS
learning_rate = 0.03;
num_iterations = 1000;
w_vector = zeros(2, 1); % 'w_vector' now holds both [b; w]

%% 4. TASK 2: CALCULATE INITIAL COST
% This section is for Task 2.
% You must create the variable: first_cost

% BEGIN EDITABLE REGION (Task 2)

% TODO: Calculate the cost for the initial weights (w_vector, which is all zeros).
% This tests your cost function formula in isolation.
% HINT: You will need to calculate 'predictions' and 'error' first.
%
% predictions = ...
% error = ...
% first_cost = ...

% --- Placeholder (remove this) ---
first_cost = 0;

% END EDITABLE REGION (Task 2)


%% 5. TASK 3: RUN GRADIENT DESCENT
% This section is for Task 3.
% You must correctly update: cost_history(iter), gradient_vector, and w_vector
cost_history = zeros(num_iterations, 1);

for iter = 1:num_iterations

    % BEGIN EDITABLE REGION (Task 3)
    
    % A) Make predictions and calculate error
    predictions = X_train * w_vector;
    error = predictions - y;

    % B) Calculate the cost (how wrong we are)
    %    This is the code for the "compute_cost" task
    %    Store the cost in the cost_history vector for this iteration.
    %
    % cost_history(iter) = ...
    
    % C) Calculate the gradient (which way is "downhill")
    %    This is the code for the "compute_gradient" task
    %    This MUST be a single, vectorized line of code.
    %
    % gradient_vector = ...
    
    % D) Update the weights (take one step downhill)
    %
    % w_vector = ...
    
    % --- Placeholders (remove these) ---
    cost_history(iter) = 0;
    gradient_vector = zeros(2,1);
    w_vector = zeros(2,1);
    
    % END EDITABLE REGION (Task 3)

end

%% 6. VISUALIZE RESULTS (for student reference)
% We need to "un-normalize" the weights to get the real-world answer
final_w = w_vector(2) / sigma;
final_b = w_vector(1) - (w_vector(2) * mu / sigma);



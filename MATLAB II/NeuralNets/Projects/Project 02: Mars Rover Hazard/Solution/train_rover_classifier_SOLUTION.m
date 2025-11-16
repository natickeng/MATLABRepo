% This is the "Reference Solution" for Project 2: Logistic Regression.
%
% We will build a model to classify terrain as "Safe" (0)
% or "Hazardous" (1).

% --- This file was created with assistance from Gemini. ---

%% 1. LOAD AND VISUALIZE DATA
% We load the new dataset for classification.
load('rover_hazard_data.mat');
% sensor_readings is [m x 2]
% terrain_labels is [m x 1]
num_samples = length(terrain_labels); 

% (We won't plot here, but you can see the data
%  by running 'generateHazardData.m' if you wish)


%% 2. NORMALIZE FEATURES (Task 1)
% This task is identical to Project 1, but now
% we normalize an [m x 2] matrix.
%
% B E G I N    E D I T A B L E    R E G I O N    1
%
% TODO: Complete this section.
% You must create three variables: mu, sigma, and X_norm.
%
% HINT: You are normalizing the `sensor_readings` variable.
% HINT: 'normalize()' works on matrices!
% HINT: If you do it manually, 'mu' and 'sigma' will be [1 x 2] vectors.
%       (e.g., mu = mean(sensor_readings))
%       This is correct! The (X - mu) ./ sigma formula still works.

% --- START SOLUTION (Task 1) ---

% --- Option 1: The "MATLAB Way" (Recommended) ---
[X_norm, mu, sigma] = normalize(sensor_readings);

% --- Option 2: "From Scratch" ---
% mu = mean(sensor_readings);
% sigma = std(sensor_readings, 0, 1); % Use std(X, 0, 1) for population std
% X_norm = (sensor_readings - mu) ./ sigma;

% --- END SOLUTION (Task 1) ---
%
% E N D    E D IT A B L E    R E G I O N    1
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D I T
% -------------------------------------------------------------------------
% Add a column of ones to X (the intercept term)
% X_train will now be [m x 3]
X_train = [ones(num_samples, 1), X_norm];
% -------------------------------------------------------------------------


%% 3. SET HYPERPARAMETERS
learning_rate = 0.05;
num_iterations = 1000;
% 'weight_vec' now holds [b; w1; w2]
weight_vec = zeros(3, 1); 


%% 4. TASK 2: CALCULATE INITIAL COST (Log Loss)
% This section is for Task 2.
%
% B E G I N    E D I T A B L E    R E G I O N    2
%
% TODO: Calculate the cost for the *initial* weights (which are all zero).
%
% This is a NEW cost function (Log Loss), not MSE.
%
% 1. Calculate 'predictions' using your 'sigmoid.m' function.
%    (HINT: z = X_train * weight_vec)
% 2. Calculate the 'first_cost' using the Log Loss formula.
%
% HINT: The vectorized formula for Log Loss is:
% J = (1/m) * sum( -y' * log(p) - (1-y)' * log(1-p) )
%
% Where: m = num_samples
%        y = terrain_labels
%        p = predictions
%
% (Make sure your 'sigmoid.m' file is saved in the same folder!)

% --- START SOLUTION (Task 2) ---

% 1. Calculate z, then pass to sigmoid to get predictions
z = X_train * weight_vec;
predictions = sigmoid(z);

% 2. Calculate cost using the vectorized Log Loss formula
%    log() is the natural log (ln), which is correct.
first_cost = (1 / num_samples) * ...
    sum( -terrain_labels' * log(predictions) - (1 - terrain_labels)' * log(1 - predictions) );

% --- END SOLUTION (Task 2) ---
%
% E N D    E D I T A B L E    R E G I O N    2
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D I T
% -------------------------------------------------------------------------
cost_history = zeros(num_iterations, 1);
% -------------------------------------------------------------------------


%% 5. TASK 3: RUN GRADIENT DESCENT
% This section is for Task 3.
%
% B E G I N    E D I T A B L E    R E G I O N    3
%
% TODO: Complete the gradient descent loop.
%
for iter = 1:num_iterations
    
    % --- START SOLUTION (Task 3) ---
    
    %
    % A) Calculate the 'predictions' (using sigmoid)
    %
    z = X_train * weight_vec;
    predictions = sigmoid(z);

    %
    % B) Calculate the 'error' vector
    %
    error = predictions - terrain_labels;
    
    %
    % C) Calculate the cost for this iteration and store it
    %
    cost_history(iter) = (1 / num_samples) * ...
        sum( -terrain_labels' * log(predictions) - (1 - terrain_labels)' * log(1 - predictions) );
    
    %
    % D) Calculate the gradient (which way is "downhill")
    %    This is the "magic": the formula is identical to
    %    Linear Regression's gradient formula.
    %
    gradient_vector = (1 / num_samples) * (X_train' * error);
    
    %
    % E) Update the weights (take one step downhill)
    %
    weight_vec = weight_vec - (learning_rate * gradient_vector);
    
    % --- END SOLUTION (Task 3) ---
    
end
%
% E N D    E D I T A B L E    R E G I O N    3
%
% -------------------------------------------------------------------------
% L O C K E D    C O D E    -    D O    N O T    E D I T
% -------------------------------------------------------------------------

%% 6. VISUALIZE RESULTS
% (Plotting the 2D decision boundary is complex, so we will
%  just plot the cost history to confirm our model learned!)
fprintf('Gradient Descent complete.\n');
fprintf('Final weight_vec (b, w1, w2):\n');

% --- START BUGFIX ---
% The starter code had a typo 'weight_seqc'. Corrected to 'weight_vec'.
disp(weight_vec);
% --- END BUGFIX ---

% Plot the cost history
figure(1);
plot(1:num_iterations, cost_history, '-b', 'LineWidth', 2);
title('Cost (J) over Iterations (Log Loss)');
xlabel('Number of Iterations');
ylabel('Cost (J)');
grid on;

fprintf('A "downward-sloping" Cost History plot means your model learned!\n');
%% Instructor Script: Generate Pre-trained Weights
% Run this script once to create 'trained_model.mat'.
% Upload the resulting file to the MATLAB Grader assignment.

rng(42); % Fixed seed for a "Good" model

% 1. Load Data
N = 200;
[X_train, Y_train_ohe] = load_donut_data(N);
input_size = 2; hidden_size = 5; output_size = 2;

% 2. Initialize Weights
W1 = 0.05 * randn(input_size, hidden_size);
b1 = zeros(1, hidden_size);
W2 = 0.05 * randn(hidden_size, output_size);
b2 = zeros(1, output_size);

% 3. Train (Overfit slightly to ensure high accuracy for students)
learning_rate = 0.5;
for i = 1:5000
    % Forward
    Z1 = X_train * W1 + b1; A1 = tanh(Z1);
    Z2 = A1 * W2 + b2;      P  = softmax(Z2);
    
    % Backward
    dZ2 = P - Y_train_ohe;
    dZ1 = (dZ2 * W2') .* (1 - A1.^2);
    
    % Update
    W2 = W2 - learning_rate * (A1' * dZ2)/N;
    b2 = b2 - learning_rate * sum(dZ2)/N;
    W1 = W1 - learning_rate * (X_train' * dZ1)/N;
    b1 = b1 - learning_rate * sum(dZ1)/N;
end

% 4. Save Weights to .mat file
save('trained_model.mat', 'W1', 'b1', 'W2', 'b2');
disp('Success: trained_model.mat generated.');

%% Helper Functions
function [X, Y_ohe] = load_donut_data(N)
    N_half = floor(N/2);
    r1 = rand(N_half,1)*3; t1 = rand(N_half,1)*2*pi;
    X1 = [r1.*cos(t1), r1.*sin(t1)]; Y1 = repmat([1,0], N_half, 1);
    r2 = rand(N_half,1)*2+5; t2 = rand(N_half,1)*2*pi;
    X2 = [r2.*cos(t2), r2.*sin(t2)]; Y2 = repmat([0,1], N_half, 1);
    X = [X1; X2]; Y_ohe = [Y1; Y2];
end

function P = softmax(Z)
    exp_Z = exp(Z - max(Z,[],2));
    P = exp_Z ./ sum(exp_Z,2);
end
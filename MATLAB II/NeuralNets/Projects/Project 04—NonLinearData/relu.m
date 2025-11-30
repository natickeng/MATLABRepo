%% Visualization: Neural Network Training & Results (ReLU Version)
rng(1); % Fixed seed for consistent results

%% 1. Setup & Training
disp('Training Network with ReLU...');

% Load Data
[X_train, Y_ohe] = load_donut_data_placeholder();
[N, input_size] = size(X_train);
hidden_size = 50;
output_size = 2;
learning_rate = 0.01; % Lowered slightly for ReLU stability

% Initialize Weights
% Note: ReLU often benefits from slightly different initialization, 
% but we will keep it simple here.
W1 = 0.01 * randn(input_size, hidden_size);
b1 = zeros(1, hidden_size);
W2 = 0.01 * randn(hidden_size, output_size);
b2 = zeros(1, output_size);

% Training Loop
num_iters = 1000;
cost_history = zeros(num_iters, 1);

for iter = 1:num_iters
    % --- Forward ---
    Z1 = X_train * W1 + b1;
    
    % CHANGE 1: Use ReLU (max of 0 and Z)
    A1 = max(0, Z1);
    
    Z2 = A1 * W2 + b2;
    P  = softmax(Z2);
    
    % Calculate Cost
    J = -(1/N) * sum(sum(Y_ohe .* log(P)));
    cost_history(iter) = J;

    % --- Backward ---
    dZ2 = P - Y_ohe;
    dW2 = (A1' * dZ2) / N;
    db2 = sum(dZ2, 1) / N;
    
    % CHANGE 2: Derivative of ReLU
    % If Z1 > 0, derivative is 1. If Z1 <= 0, derivative is 0.
    % We use the logical mask (Z1 > 0) to zero out the gradients for inactive neurons.
    dZ1 = (dZ2 * W2') .* (Z1 > 0);
    
    dW1 = (X_train' * dZ1) / N;
    db1 = sum(dZ1, 1) / N;
    
    % Update
    W2 = W2 - learning_rate * dW2;
    b2 = b2 - learning_rate * db2;
    W1 = W1 - learning_rate * dW1;
    b1 = b1 - learning_rate * db1;
end

%% 2. Plotting the Results

% FIGURE 1: The Learning Curve
figure(1);
plot(cost_history, 'LineWidth', 2, 'Color', [0.8500, 0.3250, 0.0980]); % Orange for ReLU
title('Learning Curve (ReLU)');
xlabel('Iteration Number');
ylabel('Cost');
grid on;
xlim([0, num_iters]);

text(50, cost_history(1), ['Start Cost: ' num2str(cost_history(1), '%.3f')], 'FontSize', 10);
text(num_iters-300, cost_history(end)+0.05, ['Final Cost: ' num2str(cost_history(end), '%.3f')], 'FontSize', 10);

disp('Plot 1 Generated: Learning Curve');

% FIGURE 2: The Learned Decision Boundary
figure(2);
hold on;
title('Visualizing the Learned Boundary (ReLU)');
xlabel('Density'); ylabel('Vibration');

% 2a. Plot original data
scatter(X_train(Y_ohe(:,1)==1, 1), X_train(Y_ohe(:,1)==1, 2), 50, 'b', 'filled', 'DisplayName', 'Safe');
scatter(X_train(Y_ohe(:,2)==1, 1), X_train(Y_ohe(:,2)==1, 2), 50, 'r', 'filled', 'DisplayName', 'Hazard');

% 2b. Generate grid
x_min = min(X_train(:,1)) - 1; x_max = max(X_train(:,1)) + 1;
y_min = min(X_train(:,2)) - 1; y_max = max(X_train(:,2)) + 1;
[xx, yy] = meshgrid(x_min:0.1:x_max, y_min:0.1:y_max);
grid_X = [xx(:), yy(:)];

% 2c. Forward pass on the grid (USING RELU)
Z1_grid = grid_X * W1 + b1;
% CHANGE 3: Use ReLU for visualization too
A1_grid = max(0, Z1_grid); 

Z2_grid = A1_grid * W2 + b2;
P_grid = softmax(Z2_grid);
[~, predictions] = max(P_grid, [], 2);

% 2d. Contour plot
predictions = reshape(predictions, size(xx));
contour(xx, yy, predictions, [1.5 1.5], 'k-', 'LineWidth', 2, 'DisplayName', 'Decision Boundary');
legend('Location', 'best');
axis equal;
hold off;

disp('Plot 2 Generated: Decision Boundary');

%% === HELPER FUNCTIONS ===
function [X, Y_ohe] = load_donut_data_placeholder()
    N_inner = 50; N_outer = 50;
    theta_in = 2*pi*rand(N_inner,1); r_in = rand(N_inner,1) * 3;
    X_in = [r_in.*cos(theta_in), r_in.*sin(theta_in)];
    Y_in = repmat([1, 0], N_inner, 1);
    theta_out = 2*pi*rand(N_outer,1); r_out = rand(N_outer,1) * 2 + 5; 
    X_out = [r_out.*cos(theta_out), r_out.*sin(theta_out)];
    Y_out = repmat([0, 1], N_outer, 1);
    X = [X_in; X_out]; Y_ohe = [Y_in; Y_out];
end

function P = softmax(Z)
    Z_stable = Z - max(Z, [], 2);
    exp_Z = exp(Z_stable);
    P = exp_Z ./ sum(exp_Z, 2);
end
%% Visualization: Neural Network Training & Results
rng(1); % Fixed seed for consistent results

%% 1. Setup & Training (Reference Solution Logic)
disp('Training Network...');

% Load Data
[X_train, Y_ohe] = load_donut_data_placeholder();
[N, input_size] = size(X_train);
hidden_size = 5;
output_size = 2;
learning_rate = 0.5;

% Initialize Weights
W1 = 0.01 * randn(input_size, hidden_size);
b1 = zeros(1, hidden_size);
W2 = 0.01 * randn(hidden_size, output_size);
b2 = zeros(1, output_size);

% Training Loop
num_iters = 1000;
cost_history = zeros(num_iters, 1);

for iter = 1:num_iters
    % Forward
    Z1 = X_train * W1 + b1;
    A1 = tanh(Z1);
    Z2 = A1 * W2 + b2;
    P  = softmax(Z2);
    
    % Calculate Cost
    J = -(1/N) * sum(sum(Y_ohe .* log(P)));
    cost_history(iter) = J;

    % Backward
    dZ2 = P - Y_ohe;
    dW2 = (A1' * dZ2) / N;
    db2 = sum(dZ2, 1) / N;
    
    dZ1 = (dZ2 * W2') .* (1 - A1.^2);
    dW1 = (X_train' * dZ1) / N;
    db1 = sum(dZ1, 1) / N;
    
    % Update
    W2 = W2 - learning_rate * dW2;
    b2 = b2 - learning_rate * db2;
    W1 = W1 - learning_rate * dW1;
    b1 = b1 - learning_rate * db1;
end

%% 2. Plotting the Results

% FIGURE 1: The Learning Curve (Reduced Cost)
figure(1);
plot(cost_history, 'LineWidth', 2, 'Color', [0, 0.4470, 0.7410]); % Standard MATLAB Blue
title('Learning Curve: Cost vs. Iterations');
xlabel('Iteration Number');
ylabel('Cost (Cross-Entropy Error)');
grid on;
xlim([0, num_iters]);
% Annotate the start and end
text(50, cost_history(1), ['Start Cost: ' num2str(cost_history(1), '%.3f')], 'FontSize', 10);
text(num_iters-300, cost_history(end)+0.05, ['Final Cost: ' num2str(cost_history(end), '%.3f')], 'FontSize', 10);

disp('Plot 1 Generated: Learning Curve');

% FIGURE 2: The Learned Decision Boundary (The Donut)
figure(2);
hold on;
title('Visualizing the Learned "Donut" Boundary');
xlabel('Density'); ylabel('Vibration');

% 2a. Plot original data
scatter(X_train(Y_ohe(:,1)==1, 1), X_train(Y_ohe(:,1)==1, 2), 50, 'b', 'filled', 'DisplayName', 'Safe (Inner)');
scatter(X_train(Y_ohe(:,2)==1, 1), X_train(Y_ohe(:,2)==1, 2), 50, 'r', 'filled', 'DisplayName', 'Hazard (Outer)');

% 2b. Generate a grid of points to visualize the decision surface
x_min = min(X_train(:,1)) - 1; x_max = max(X_train(:,1)) + 1;
y_min = min(X_train(:,2)) - 1; y_max = max(X_train(:,2)) + 1;
[xx, yy] = meshgrid(x_min:0.1:x_max, y_min:0.1:y_max);
grid_X = [xx(:), yy(:)];

% 2c. Forward pass on the grid (Predict regions)
Z1_grid = grid_X * W1 + b1;
A1_grid = tanh(Z1_grid);
Z2_grid = A1_grid * W2 + b2;
P_grid = softmax(Z2_grid);
[~, predictions] = max(P_grid, [], 2); % 1 for Safe, 2 for Hazard

% 2d. Contour plot of the boundary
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
%% Visualize the "Donut Hole" Data Distribution
% This script generates the non-linearly separable dataset used in Project 4.
% It plots the "Safe" inner cluster and the "Hazard" outer ring.

% 1. Setup
rng(1); % Fixed seed for reproducibility
figure(1); clf; hold on;
axis equal; grid on;

% 2. Generate Data
N_inner = 100; % Number of Safe samples
N_outer = 100; % Number of Hazard samples

% Generate Inner Circle (Safe - Class 1)
% Radius random between 0 and 3
theta_in = 2*pi*rand(N_inner,1);
r_in = rand(N_inner,1) * 3; 
X_in = [r_in.*cos(theta_in), r_in.*sin(theta_in)];

% Generate Outer Ring (Hazard - Class 2)
% Radius random between 5 and 7
theta_out = 2*pi*rand(N_outer,1);
r_out = rand(N_outer,1) * 2 + 5; 
X_out = [r_out.*cos(theta_out), r_out.*sin(theta_out)];

% 3. Plotting
disp('Plotting data...');

% Plot Safe Zone (Blue)
scatter(X_in(:,1), X_in(:,2), 60, 'b', 'filled', ...
    'DisplayName', 'Safe (Inner Cluster)');

% Plot Hazard Zone (Red)
scatter(X_out(:,1), X_out(:,2), 60, 'r', 'filled', ...
    'DisplayName', 'Hazard (Outer Ring)');

% 4. Styling
title('The "Donut Hole" Problem: Non-Linear Data');
xlabel('Density');
ylabel('Vibration');
legend('Location', 'best');
set(gca, 'FontSize', 12);

disp('Visualization Complete.');
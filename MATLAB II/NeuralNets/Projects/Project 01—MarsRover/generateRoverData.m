% This script generates a simple, noisy linear dataset for Project 1.
% Run this file once to create 'data_linear_regression.mat'.

% --- This file was created with assistance from Gemini. ---

clc;
clear;

% 1. Define the "true" parameters
true_w = 2.5;
true_b = 5.0;
m = 100; % Number of data points

% 2. Generate the independent variable X
X = (1:m)';  % A simple vector from 1 to 100

% 3. Generate the dependent variable y with some random noise
noise = 15 * randn(m, 1); % Gaussian noise
y = (true_w * X) + true_b + noise;

% 4. Save the data to a .mat file
save('rover_power_data.mat', 'X', 'y');

% 5. (Optional) Plot the data to verify
figure;
scatter(X, y);
title('Project 1 Dataset (Noisy Linear Data)');
xlabel('Feature (X)');
ylabel('Output (y)');
grid on;

fprintf('Dataset "data_linear_regression.mat" created successfully.\n');

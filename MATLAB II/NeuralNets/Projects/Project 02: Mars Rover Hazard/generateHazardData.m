% This script generates a simple, 2D dataset for Project 2:
% Logistic Regression.
%
% It creates two "blobs" of data that are linearly separable.
% Run this file once to create 'rover_hazard_data.mat'.

% --- This file was created with assistance from Gemini. ---

% Do NOT clear the workspace, per MATLAB Grader best practices
fprintf('Generating Project 2 data...\n');

% 1. Define parameters for our two classes
num_samples_per_class = 100;
m = num_samples_per_class * 2; % Total samples

% Class 0: "Safe"
mu_safe = [3, 4];           % Mean (center) of the "Safe" blob
cov_safe = [2, 0.5; 0.5, 1]; % Covariance (shape) of the "Safe" blob

% Class 1: "Hazardous"
mu_hazard = [8, 10];        % Mean (center) of the "Hazardous" blob
cov_hazard = [2, -0.5; -0.5, 1.5]; % Covariance (shape) of the "Hazardous" blob

% 2. Generate the data using multivariate normal distribution
% We need the Statistics and Machine Learning Toolbox for 'mvnrnd'
try
    data_safe = mvnrnd(mu_safe, cov_safe, num_samples_per_class);
    data_hazard = mvnrnd(mu_hazard, cov_hazard, num_samples_per_class);
catch ME
    if strcmp(ME.identifier, 'stats:mvnrnd:TooFewInputs') || contains(ME.message, 'mvnrnd')
        fprintf('Error: ''mvnrnd'' function not found.\n');
        fprintf('This script requires the Statistics and Machine Learning Toolbox.\n');
        fprintf('Using a simpler ''randn'' fallback to generate data.\n');
        
        % Fallback using randn (less control over blob shape, but works)
        data_safe = repmat(mu_safe, num_samples_per_class, 1) + randn(num_samples_per_class, 2) * 1.5;
        data_hazard = repmat(mu_hazard, num_samples_per_class, 1) + randn(num_samples_per_class, 2) * 1.5;
    else
        rethrow(ME);
    end
end

% 3. Combine into final X and y matrices
% X will be our [m x 2] matrix of features
X = [data_safe; data_hazard]; 

% y will be our [m x 1] vector of labels
y = [zeros(num_samples_per_class, 1); ones(num_samples_per_class, 1)];

% 4. Rename variables for the project narrative
sensor_readings = X;
terrain_labels = y;

% 5. Save the data to a .mat file
save('rover_hazard_data.mat', 'sensor_readings', 'terrain_labels');

% 6. (Optional) Plot the data to verify
figure;
hold on;
% Plot "Safe" (Class 0)
plot(X(y==0, 1), X(y==0, 2), 'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (0)');
% Plot "Hazardous" (Class 1)
plot(X(y==1, 1), X(y==1, 2), 'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (1)');

title('Project 2 Dataset: Rover Hazard Detector');
xlabel('Feature 1: Ground Density');
ylabel('Feature 2: Terrain Vibration');
legend;
grid on;
hold off;

fprintf('Dataset "rover_hazard_data.mat" created successfully with %d samples.\n', m);
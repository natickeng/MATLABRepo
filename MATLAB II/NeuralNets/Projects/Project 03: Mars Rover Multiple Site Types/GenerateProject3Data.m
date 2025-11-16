% This script generates a 2D dataset for Project 3:
% Multi-Class Logistic Regression (Softmax).
%
% It creates three "blobs" of data that are linearly separable.
% Run this file once to create 'rover_multiclass_data.mat'.
%
% Labels: 0=Hazardous, 1=Safe, 2=Interesting
%
% --- This file was created with assistance from Gemini. ---

% Do NOT clear the workspace, per MATLAB Grader best practices
fprintf('Generating Project 3 (Multi-Class) data...\n');

%% 1. Define parameters for our three classes
num_samples_per_class = 80;
num_samples_total = num_samples_per_class * 3; % Total samples

% Class 0: "Hazardous"
mu_hazard = [3, 10];        % Mean (center) of the "Hazardous" blob
cov_hazard = [2, 0.5; 0.5, 1]; % Covariance (shape)

% Class 1: "Safe"
mu_safe = [4, 3];           % Mean (center) of the "Safe" blob
cov_safe = [1.5, -0.5; -0.5, 1.5]; % Covariance (shape)

% Class 2: "Interesting" (Science Target)
mu_interest = [10, 6];      % Mean (center) of the "Interesting" blob
cov_interest = [1, 0; 0, 1.5];  % Covariance (shape)

%% 2. Generate the data
% We need the Statistics and Machine Learning Toolbox for 'mvnrnd'
try
    data_hazard = mvnrnd(mu_hazard, cov_hazard, num_samples_per_class);
    data_safe = mvnrnd(mu_safe, cov_safe, num_samples_per_class);
    data_interest = mvnrnd(mu_interest, cov_interest, num_samples_per_class);
catch ME
    if strcmp(ME.identifier, 'stats:mvnrnd:TooFewInputs') || contains(ME.message, 'mvnrnd')
        fprintf('Error: ''mvnrnd'' function not found.\n');
        fprintf('This script requires the Statistics and Machine Learning Toolbox.\n');
        fprintf('Using a simpler ''randn'' fallback to generate data.\n');
        
        % Fallback using randn (less control over blob shape, but works)
        data_hazard = repmat(mu_hazard, num_samples_per_class, 1) + randn(num_samples_per_class, 2) * 1.5;
        data_safe = repmat(mu_safe, num_samples_per_class, 1) + randn(num_samples_per_class, 2) * 1.5;
        data_interest = repmat(mu_interest, num_samples_per_class, 1) + randn(num_samples_per_class, 2) * 1.5;
    else
        rethrow(ME);
    end
end

%% 3. Combine into final X and y matrices
% all_readings will be our [m x 2] matrix of features
all_readings = [data_hazard; data_safe; data_interest]; 

% all_labels will be our [m x 1] vector of labels
% We use 0, 1, and 2
all_labels = [
    zeros(num_samples_per_class, 1);  % 0 = Hazardous
    ones(num_samples_per_class, 1);   % 1 = Safe
    2 * ones(num_samples_per_class, 1)  % 2 = Interesting
];

% 4. Rename variables for the project narrative
sensor_readings = all_readings;
terrain_labels = all_labels;

%% 5. Save the data to a .mat file
save('rover_multiclass_data.mat', 'sensor_readings', 'terrain_labels');

%% 6. (Optional) Plot the data to verify
figure;
hold on;
% Plot "Hazardous" (Class 0)
plot(all_readings(all_labels==0, 1), all_readings(all_labels==0, 2), ...
     'rx', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Hazardous (0)');
     
% Plot "Safe" (Class 1)
plot(all_readings(all_labels==1, 1), all_readings(all_labels==1, 2), ...
     'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Safe (1)');
     
% Plot "Interesting" (Class 2)
plot(all_readings(all_labels==2, 1), all_readings(all_labels==2, 2), ...
     'gd', 'MarkerFaceColor', 'g', 'MarkerSize', 8, 'DisplayName', 'Interesting (2)');

title('Project 3 Dataset: Multi-Class Sensor Data');
xlabel('Sensor 1: Ground Density');
ylabel('Sensor 2: Terrain Vibration');
legend;
grid on;
hold off;

fprintf('Dataset "rover_multiclass_data.mat" created successfully with %d samples.\n', num_samples_total);
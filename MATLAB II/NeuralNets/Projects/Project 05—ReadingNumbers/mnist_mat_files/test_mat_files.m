% TEST_MNIST_FILE
% Visual sanity check for the generated .mat files.

clear; clc;

% 1. Load the subset file
filename = 'mnist_grader_subset.mat';
if ~isfile(filename)
    error('File not found! Make sure you run the creation script first.');
end
fprintf('Loading %s...\n', filename);
load(filename); 

% 2. Check Dimensions
% We expect N rows and 785 columns (1 label + 784 pixels)
[n_rows, n_cols] = size(mnist_train_subset);
fprintf('Data Dimensions: %d rows, %d columns.\n', n_rows, n_cols);

if n_cols ~= 785
    warning('Unexpected number of columns! Expected 785.');
else
    fprintf('Dimensions look correct.\n');
end

% 3. Visual Check - Plot Random Samples
figure;
for i = 1:4
    % Pick a random index
    idx = randi(n_rows);
    
    % Extract row
    sample_row = mnist_train_subset(idx, :);
    
    % Label is column 1
    label = sample_row(1);
    
    % Pixels are columns 2 to end
    pixels = sample_row(2:end);
    
    % Reshape: 784 -> 28x28
    % Note: We transpose (') because MATLAB fills columns first
    img = reshape(pixels, 28, 28)'; 
    
    % Plot
    subplot(2, 2, i);
    imshow(uint8(img)); % Convert to uint8 for display if it's not already
    title(sprintf('Row %d: Label = %d', idx, label));
end
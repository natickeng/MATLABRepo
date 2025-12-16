% CREATE_MNIST_MAT_FILES
% This script reads the raw MNIST binary files (downloaded from Yann LeCun's site)
% and converts them into .mat files for use in the Grader curriculum.
%
% Files required in current directory:
%   train-images-idx3-ubyte
%   train-labels-idx1-ubyte
%   t10k-images-idx3-ubyte
%   t10k-labels-idx1-ubyte

clear; clc;

%% 1. Define File Names
files.train_img = 'train-images.idx3-ubyte';
files.train_lbl = 'train-labels.idx1-ubyte';
files.test_img  = 't10k-images.idx3-ubyte';
files.test_lbl  = 't10k-labels.idx1-ubyte';

% Verify files exist
if ~isfile(files.train_img) || ~isfile(files.train_lbl)
    error('Raw MNIST files not found. Please upload the "-ubyte" files.');
end

%% 2. Load and Process Training Data
fprintf('Processing Training Data...\n');
X_train_raw = loadMNISTImages(files.train_img); % Returns 784 x N (Double 0-1) or similar
Y_train_raw = loadMNISTLabels(files.train_lbl); % Returns N x 1

% Transpose X to be N x 784
X_train_raw = X_train_raw'; 

% Combine into a single matrix to mimic the CSV structure: [Label, Pixels]
% We convert back to 0-255 uint8 to save space and force students to normalize
TrainData_Full = [Y_train_raw, X_train_raw * 255]; 

%% 3. Load and Process Test Data
fprintf('Processing Test Data...\n');
X_test_raw = loadMNISTImages(files.test_img);
Y_test_raw = loadMNISTLabels(files.test_lbl);

% Transpose X to be N x 784
X_test_raw = X_test_raw';

% Combine
TestData_Full = [Y_test_raw, X_test_raw * 255];

%% 4. Save Full Dataset
fprintf('Saving mnist_full.mat...\n');
% Save variables named 'train_data' and 'test_data'
train_data = TrainData_Full;
test_data = TestData_Full;
save('mnist_full.mat', 'train_data', 'test_data');

%% 5. Create Grader Subsets
% Grader often times out with 60,000 samples. We create a subset.
fprintf('Creating Grader Subsets...\n');

% Settings for Grader
subset_size = 2000; % Enough to learn, small enough to run fast
test_subset_size = 500;

% Randomly sample rows
rng(42); % Fixed seed for reproducibility
rand_indices_train = randperm(size(train_data, 1), subset_size);
rand_indices_test = randperm(size(test_data, 1), test_subset_size);

% Extract subsets
mnist_train_subset = train_data(rand_indices_train, :);
mnist_test_subset = test_data(rand_indices_test, :);

% Save to a separate file for Grader upload
save('mnist_grader_subset.mat', 'mnist_train_subset', 'mnist_test_subset');

fprintf('Done! Files created:\n 1. mnist_full.mat\n 2. mnist_grader_subset.mat\n');

%% --- Helper Functions ---

function images = loadMNISTImages(filename)
    % Read the images file
    fp = fopen(filename, 'rb');
    if fp == -1
        error('Could not open file: %s', filename);
    end
    
    magic = fread(fp, 1, 'int32', 0, 'ieee-be');
    numImages = fread(fp, 1, 'int32', 0, 'ieee-be');
    numRows = fread(fp, 1, 'int32', 0, 'ieee-be');
    numCols = fread(fp, 1, 'int32', 0, 'ieee-be');
    
    images = fread(fp, inf, 'unsigned char');
    images = reshape(images, numCols, numRows, numImages);
    images = permute(images,[2 1 3]);
    
    % Reshape to 784 x N
    images = reshape(images, size(images, 1) * size(images, 2), size(images, 3));
    % Convert to double 0-1 range for initial processing
    images = double(images) / 255;
    
    fclose(fp);
end

function labels = loadMNISTLabels(filename)
    % Read the labels file
    fp = fopen(filename, 'rb');
    if fp == -1
        error('Could not open file: %s', filename);
    end
    
    magic = fread(fp, 1, 'int32', 0, 'ieee-be');
    numLabels = fread(fp, 1, 'int32', 0, 'ieee-be');
    
    labels = fread(fp, inf, 'unsigned char');
    
    fclose(fp);
end
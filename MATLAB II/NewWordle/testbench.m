%% REFRACTORED WORDLE TESTBENCH V01
% This script tests the decoupled student functions:
% 1. getBestGuess()
% 2. filterWordList()
%
% Developed with the assistance of Google Gemini

%% 1. SETUP AND LOAD DATA
clear; clc;
fprintf('Starting Refactored Wordlebot Testbench...\n');

% Load data if not present
if ~exist('matchCodes', 'var')
    fprintf('Loading WordleData.mat... ');
    load('WordleData.mat', 'wordstr', 'matchCodes', 'initProb');
    fprintf('Done.\n');
end

% Load solution list
if exist('possible_words.txt', 'file')
    xx = readtable("possible_words.txt","ReadVariableNames", false);
    solutions = xx.Var1;
else
    % Fallback if text file missing, use first 100 words of wordstr
    warning('possible_words.txt not found. Using subset of dictionary.');
    solutions = wordstr(1:100);
end

% Indices for the full dictionary
allWordIndices = 1:numel(wordstr);

%% 2. CONFIGURATION
numTestWords = 50; % Set to -1 for ALL words
if numTestWords == -1
    testIndices = 1:numel(solutions);
else
    testIndices = randperm(numel(solutions), numTestWords);
end

guessDistribution = zeros(1, length(testIndices));

%% 3. MAIN TEST LOOP
fprintf('Testing on %d words...\n', length(testIndices));
tic;

for i = 1:length(testIndices)
    solIndexInTable = testIndices(i);
    targetWord = solutions{solIndexInTable};
    
    % Find the index of the target word in the main dictionary
    targetIndex = find(strcmp(wordstr, targetWord));
    
    % Initialize Game State
    remainingIndices = allWordIndices;
    guessHistoryIndices = [];
    numGuesses = 0;
    solved = false;
    
    % --- THE GAME LOOP ---
    while ~solved
        numGuesses = numGuesses + 1;
        
        % A. STUDENT FUNCTION: Pick a guess
        % We pass the current state to the student's logic
        guessIndex = getBestGuess(remainingIndices, allWordIndices, matchCodes, numGuesses, guessHistoryIndices);
        
        % Update History
        guessHistoryIndices(end+1) = guessIndex;
        
        % B. TESTBENCH: Calculate Feedback (The "Oracle")
        % In a real game, the user would input this. Here, we look it up.
        % The matchCodes matrix stores the result of (Guess vs Solution).
        feedbackCode = matchCodes(guessIndex, targetIndex);
        
        % Check for Win (242 is the code for all Green/22222)
        if feedbackCode == 242
            solved = true;
            break;
        end
        
        % C. STUDENT FUNCTION: Filter the list
        remainingIndices = filterWordList(remainingIndices, guessIndex, feedbackCode, matchCodes);
        
        % Safety break
        if isempty(remainingIndices)
            error('Word list became empty! Logic error in filterWordList.');
        end
        if numGuesses > 10
            break; % Fail safe
        end
    end
    
    guessDistribution(i) = numGuesses;
    
    % Progress bar
    if mod(i, 10) == 0
        fprintf('.');
    end
end
toc;
fprintf('\n');

%% 4. RESULTS
avgGuesses = mean(guessDistribution);
fprintf('Average Guesses: %.4f\n', avgGuesses);
histogram(guessDistribution);
title('Wordle Solver Performance');
xlabel('Guesses');
ylabel('Frequency');
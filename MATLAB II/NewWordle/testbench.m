% ---------------------------------------------------------
% FILE 4: testbench.m
% ---------------------------------------------------------
%% REFRACTORED WORDLE TESTBENCH V03 (Restored Performance)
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
    warning('possible_words.txt not found. Using subset of dictionary.');
    solutions = wordstr(1:100);
end

allWordIndices = 1:numel(wordstr);

%% 2. CONFIGURATION
numTestWords = 500; % Set to -1 for ALL words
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
        
        % A. PICK GUESS (Strategy)
        % We now pass 'initProb' to handle the first guess instantly.
        guessIndex = getBestGuess(remainingIndices, allWordIndices, matchCodes, numGuesses, guessHistoryIndices, initProb);
        
        guessHistoryIndices(end+1) = guessIndex;
        
        % B. ORACLE (Feedback)
        feedbackCode = matchCodes(guessIndex, targetIndex);
        
        if feedbackCode == 242
            solved = true;
            break;
        end
        
        % C. UPDATE LIST (Mechanics)
        remainingIndices = filterWordList(remainingIndices, guessIndex, feedbackCode, matchCodes);
        
        if isempty(remainingIndices)
            error('Word list became empty! Logic error in filterWordList.');
        end
        if numGuesses > 15
            break; % Fail safe
        end
    end
    
    guessDistribution(i) = numGuesses;
    if mod(i, 100) == 0
        fprintf('+');
    elseif mod(i, 10) == 0
        fprintf('.'); 
    end
end
toc;
fprintf('\n');

%% 4. RESULTS & GRADING
avgGuesses = mean(guessDistribution);
fprintf('Average Guesses: %.4f\n', avgGuesses);

if avgGuesses < 3.5
    score = "A+ (Oracle Tier)";
elseif avgGuesses < 3.7
    score = "A (Excellent)";
elseif avgGuesses < 4.0
    score = "B (Very Good)";
elseif avgGuesses < 4.5
    score = "C (Good)";
else
    score = "Needs Improvement";
end

fprintf('Score: %s\n', score);

histogram(guessDistribution);
title(['Wordle Performance: ' char(score)]);
xlabel('Guesses');
ylabel('Frequency');
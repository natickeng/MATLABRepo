% ---------------------------------------------------------
% FILE 1: getBestGuess.m
% ---------------------------------------------------------
function guessIndex = getBestGuess(remainingIndices, allWordIndices, matchCodes, guessNumber, guessHistoryIndices, initProb)
% GETBESTGUESS - Selects the best word to guess based on Entropy.
%
% Inputs:
%   remainingIndices    - Vector of indices for words that are still possible answers.
%   allWordIndices      - Vector of indices for the entire dictionary (1:N).
%   matchCodes          - The precomputed matrix of feedback codes.
%   guessNumber         - Integer, which guess we are on (1, 2, 3...).
%   guessHistoryIndices - Vector of indices of words already guessed.
%   initProb            - (Optional) Precomputed probabilities for the first guess.
%
% Output:
%   guessIndex - The index of the selected word in the dictionary.
%
% Developed with the assistance of Google Gemini

    % --- Strategy: Global vs Local Search ---
    
    % GUESS 1: Speed Optimization
    % Calculating entropy for 12,000 words against 12,000 solutions is slow.
    % We use the pre-calculated probability vector passed in as 'initProb'.
    if guessNumber == 1
        if nargin < 6 || isempty(initProb)
            % Fallback if initProb not provided (shouldn't happen in testbench)
            % Just pick a known good starter to save time.
            guessIndex = allWordIndices(1); 
            return;
        else
            probMat = initProb;
            candidateIndices = allWordIndices;
        end

    % GUESS 2: The "Burner" Phase
    % We have filtered the list (e.g., 500 words remain).
    % We want to find the best "burner" from the ENTIRE dictionary to 
    % split these 500 words.
    % We compare ALL candidates against REMAINING solutions.
    elseif guessNumber == 2
        candidateIndices = allWordIndices;
        
        % MATRIX SLICING IS CRITICAL FOR SPEED
        % Rows: All Candidates (12,000)
        % Cols: Remaining Solutions (~500)
        % Matrix Size: ~6 million elements (Fast for accumarray)
        currentMatchCodes = matchCodes(candidateIndices, remainingIndices);
        probMat = getProbabilities(currentMatchCodes);

    % GUESS 3+: The "Winning" Phase
    % Now we just want to win. We only look at words that could be the answer.
    % We compare REMAINING candidates against REMAINING solutions.
    else
        candidateIndices = remainingIndices;
        
        % Rows: Remaining Candidates (~50)
        % Cols: Remaining Solutions (~50)
        % Matrix Size: ~2500 elements (Instant)
        currentMatchCodes = matchCodes(candidateIndices, remainingIndices);
        probMat = getProbabilities(currentMatchCodes);
    end
    
    % --- Calculate Entropy (Bits) ---
    probMat(probMat == 0) = eps;
    entropyMatrix = probMat .* log2(1 ./ probMat);
    expectedBits = sum(entropyMatrix, 1); 
    
    % --- Pick the Best Word ---
    [~, sortedIndices] = sort(expectedBits, 'descend');
    
    for i = 1:length(sortedIndices)
        bestLocalIndex = sortedIndices(i);
        
        % Map local index back to global dictionary index
        if guessNumber == 1
             % initProb is already aligned with allWordIndices
             actualGuessIndex = allWordIndices(bestLocalIndex);
        else
             actualGuessIndex = candidateIndices(bestLocalIndex);
        end
        
        if ~ismember(actualGuessIndex, guessHistoryIndices)
            guessIndex = actualGuessIndex;
            return;
        end
    end
    
    % Fallback
    guessIndex = candidateIndices(1);
end

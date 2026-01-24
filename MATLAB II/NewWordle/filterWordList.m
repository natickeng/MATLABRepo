function guessIndex = getBestGuess(remainingIndices, allWordIndices, matchCodes, guessNumber, guessHistoryIndices)
% GETBESTGUESS - Selects the best word to guess based on Entropy.
%
% Inputs:
%   remainingIndices    - Vector of indices for words that are still possible answers.
%   allWordIndices      - Vector of indices for the entire dictionary (1:N).
%   matchCodes          - The precomputed matrix of feedback codes.
%   guessNumber         - Integer, which guess we are on (1, 2, 3...).
%   guessHistoryIndices - Vector of indices of words already guessed.
%
% Output:
%   guessIndex - The index of the selected word in the dictionary.
%
% Developed with the assistance of Google Gemini

    % --- Strategy: Aggressive vs. Conservative ---
    % If we are early in the game (Guesses 1 or 2), we search the ENTIRE
    % dictionary (allWordIndices) to find the word that splits the remaining
    % set best, even if that word cannot be the answer.
    % If we are late in the game (Guess 3+), we only guess words that
    % could actually be the answer (remainingIndices) to ensure we win.
    
    if guessNumber <= 2
        candidateIndices = allWordIndices;
    else
        candidateIndices = remainingIndices;
    end
    
    % --- Step 1: Calculate Probabilities ---
    % We need to know how the remaining words would be split up by every
    % possible candidate guess.
    % We pass ONLY the columns corresponding to 'remainingIndices' to the
    % probability function, because we only care about distinguishing between
    % the words that are left.
    currentMatchCodes = matchCodes(candidateIndices, remainingIndices);
    probMat = getProbabilities(currentMatchCodes);
    
    % --- Step 2: Calculate Entropy (Bits) ---
    % Entropy = p * log2(1/p). Higher entropy means better information.
    % We replace 0s with eps (epsilon) to avoid log(0) errors.
    probMat(probMat == 0) = eps;
    entropyMatrix = probMat .* log2(1 ./ probMat);
    
    % Sum the entropy for each word to get its total expected information.
    expectedBits = sum(entropyMatrix, 1); % Sum down the columns (observations) to get score per word
    
    % --- Step 3: Pick the Best Word ---
    % We want the word with the maximum information.
    [~, sortedIndices] = sort(expectedBits, 'descend');
    
    % Loop through sorted candidates to find the best one that hasn't been guessed yet.
    for i = 1:length(sortedIndices)
        bestLocalIndex = sortedIndices(i);
        actualGuessIndex = candidateIndices(bestLocalIndex);
        
        if ~ismember(actualGuessIndex, guessHistoryIndices)
            guessIndex = actualGuessIndex;
            return;
        end
    end
    
    % Fallback (should theoretically never reach here if logic is sound)
    guessIndex = candidateIndices(1);
end

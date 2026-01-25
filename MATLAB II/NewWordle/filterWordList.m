
% ---------------------------------------------------------
% FILE 3: filterWordList.m
% ---------------------------------------------------------
function newRemainingIndices = filterWordList(currentRemainingIndices, guessIndex, feedbackCode, matchCodes)
% FILTERWORDLIST - Reduces the list of possible words based on feedback.
%
% Inputs:
%   currentRemainingIndices - Indices of words possible BEFORE the guess.
%   guessIndex              - The index of the word we just guessed.
%   feedbackCode            - The code (0-242) returned by the game/testbench.
%   matchCodes              - The large precomputed matrix.
%
% Output:
%   newRemainingIndices     - The updated subset of valid word indices.
%
% Developed with the assistance of Google Gemini

    % --- Logic ---
    % We look at the row in 'matchCodes' corresponding to our guess.
    % We need to keep only the words from 'currentRemainingIndices'
    % that match the feedbackCode.
    
    % 1. Get the row of feedback results for the word we just guessed
    guessRow = matchCodes(guessIndex, :);
    
    % 2. OPTIMIZED FILTERING
    % Extract codes only for the relevant words
    validCodes = guessRow(currentRemainingIndices);
    
    % Create a boolean mask of matches
    matchesMask = (validCodes == feedbackCode);
    
    % Apply the mask to keep only valid indices
    newRemainingIndices = currentRemainingIndices(matchesMask);

end

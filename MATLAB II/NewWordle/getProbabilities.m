% ---------------------------------------------------------
% FILE 2: getProbabilities.m
% ---------------------------------------------------------
function probs = getProbabilities(relevantMatchCodes)
% GETPROBABILITIES - Fast calculation of feedback distribution.
%
% Input:
%   relevantMatchCodes - Rows = Candidates, Cols = Solutions
%
% Output:
%   probs - 243-by-N matrix of probabilities.
%
% Developed with the assistance of Google Gemini

    % Get dimensions
    [numCandidates, numPossibleSolutions] = size(relevantMatchCodes);
    
    % --- Vectorized Optimization using accumarray ---
    % Since we are now ensuring relevantMatchCodes is never massive 
    % (max ~12k x 500), we can use the fast vectorized approach again.
    
    % 1. Create column indices for accumarray.
    % We need a vector like [1; 2; ... N; 1; 2; ... N] corresponding to the 
    % candidate index for every element in the flattened matrix.
    colInputs = repmat((1:numCandidates)', numPossibleSolutions, 1);
    
    % 2. Reshape data into long vectors
    valInputs = relevantMatchCodes(:) + 1;
    
    % 3. Accumulate counts
    % rows = Pattern Value (1-243)
    % cols = Candidate Index (1-numCandidates)
    counts = accumarray([valInputs, colInputs], 1, [243, numCandidates]);
    
    % 4. Convert counts to probabilities
    probs = counts / numPossibleSolutions;

end

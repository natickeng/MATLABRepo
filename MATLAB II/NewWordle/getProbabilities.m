function probs = getProbabilities(relevantMatchCodes)
% GETPROBABILITIES - Fast calculation of feedback distribution.
%
% Input:
%   relevantMatchCodes - A subset of the matchCodes matrix.
%                        Rows = Candidate Guesses
%                        Cols = Possible Solutions
%
% Output:
%   probs - A 243-by-N matrix where N is the number of candidates.
%           Each column represents the probability distribution of
%           seeing patterns 0-242 for that specific candidate.
%
% Developed with the assistance of Google Gemini

    % Get dimensions
    [numCandidates, numPossibleSolutions] = size(relevantMatchCodes);
    
    % --- Vectorized Optimization using accumarray ---
    % We need to count how often each code (0-242) appears for each candidate.
    
    % 1. Create column indices to group the data by candidate word.
    % If we have 3 candidates, this looks like [1 1..; 2 2..; 3 3..]
    colIndices = repmat((1:numCandidates)', 1, numPossibleSolutions);
    
    % 2. Reshape data into long vectors for accumarray
    % valInputs: The actual feedback codes seen (0-242). We add 1 to make them 1-based indices (1-243).
    valInputs = relevantMatchCodes(:) + 1;
    colInputs = colIndices(:);
    
    % 3. Accumulate counts
    % We create a matrix of size 243 x numCandidates.
    counts = accumarray([valInputs, colInputs], 1, [243, numCandidates]);
    
    % 4. Convert counts to probabilities
    probs = counts / numPossibleSolutions;

end

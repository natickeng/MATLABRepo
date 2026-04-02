% Grader uses this file to provide this function.

function [isExact, isDiv, isMul] = createLogicMaps(N)
    % Version: V01
    % Disclosure: Developed with the assistance of Google Gemini.

    % Set up Guess (rows) and Target (columns) vectors
    % G is a column vector, T is a row vector
    G = (1:N)';
    T = 1:N;

    % 1. Exact match (Guess equals Target)
    isExact = (G == T);
    
    % 2. Target is divisible by Guess 
    % (Guess divides evenly INTO Target)
    isDiv = (mod(T, G) == 0) & ~isExact;
    
    % 3. Guess is a multiple of Target 
    % (Target divides evenly INTO Guess)
    isMul = (mod(G, T) == 0) & ~isExact;
end
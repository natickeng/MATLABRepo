% This is the "Solution" for the sigmoid function.
% It is a required helper function for Project 2.

% --- This file was created with assistance from Gemini. ---

% B E G I N    E D I T A B L E    R E G I O N
%
% TODO: Complete the sigmoid function.
%
% This function should take a scalar, vector, or matrix 'z'
% as input and return the sigmoid of every element in 'z'.
%
% The formula for sigmoid is: g(z) = 1 / (1 + e^(-z))
%
% HINT: In MATLAB, 'e' is represented by 'exp(1)'.
%       So, 'e^(-z)' is 'exp(-z)'.
% HINT: Your formula must be able to handle 'z' as a matrix.
%       (MATLAB's './' and 'exp()' already do this!)

function g = sigmoid(z)

    % --- START SOLUTION ---
    
    % The './' ensures this works element-wise for vectors/matrices
    g = 1 ./ (1 + exp(-z));
    
    % --- END SOLUTION ---
    
end

% E N D    E D I T A B L E    R E G I O N
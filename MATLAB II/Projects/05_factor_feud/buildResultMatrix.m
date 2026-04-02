% Grader provides this file to deliver this function

function M = buildResultMatrix(N)
    % buildResultMatrix: Assembles the categorical game board using logic maps
    % Version: V01
    % Disclosure: Developed with the assistance of Google Gemini.

    % 1. Get the logical stencils (the 1s and 0s maps)
    % This calls the function the students previously wrote.
    [isExact, isDiv, isMul] = createLogicMaps(N);

    % 2. Create the blank canvas
    % Initialize an N x N grid of "none" strings
    blankBoard = repmat("none", N, N);

    % 3. Lock the board with categories
    % This ensures only these four specific words can exist on the board
    categories = ["exact", "div", "mul", "none"];
    M = categorical(blankBoard, categories);

    % 4. Stamp the results using Logical Indexing
    % We use our "stencils" to paint the words onto the categorical board
    M(isExact) = "exact";
    M(isDiv)   = "div";
    M(isMul)   = "mul";
end
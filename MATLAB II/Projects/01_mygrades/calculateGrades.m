function gradeTable = calculateGrades(cats, grades)
% CALCULATEGRADES Calculates the weighted grade for a student.
%   gradeTable = calculateGrades(cats, grades) takes two tables:
%     - cats: Table containing 'Category' and 'Weight'
%     - grades: Table containing 'Assignment', 'Category', 'PointsEarned', 'PointsPossible'
%   It returns a table with the grade for each category and the final weighted total.
%
%   Developed with the assistance of Google Gemini
%   Version: V05

    % Note: Inputs are now tables, so we do not need readtable here.

    % Ensure string columns are treated as categorical for easier comparison
    % Unconditionally convert to handle cellstr, string, or existing categorical
    if ~iscategorical(cats.Category)
        cats.Category = categorical(cats.Category);
    end
    
    if ~iscategorical(grades.Category)
        grades.Category = categorical(grades.Category);
    end

    % Use groupsummary to calculate total points earned and possible per category
    % This replaces the loop with a vectorized operation
    catStats = groupsummary(grades, 'Category', 'sum', {'PointsEarned', 'PointsPossible'});
    
    % The groupsummary table has columns: Category, GroupCount, sum_PointsEarned, sum_PointsPossible
    % We need to calculate the raw grade for each category (Earned / Possible)
    
    % Join the stats with the weights table to ensure we have all categories
    % (including those with 0 assignments) and their weights.
    % 'cats' table drives the structure.
    mergedTable = outerjoin(cats, catStats, 'Keys', 'Category', 'MergeKeys', true);
    
    % Replace NaN sums (from categories with no assignments) with 0
    if any(isnan(mergedTable.sum_PointsEarned))
         mergedTable.sum_PointsEarned(isnan(mergedTable.sum_PointsEarned)) = 0;
    end
    if any(isnan(mergedTable.sum_PointsPossible))
         mergedTable.sum_PointsPossible(isnan(mergedTable.sum_PointsPossible)) = 0;
    end
    
    % Calculate the grade for each category row
    % Use a small epsilon or check for 0 to avoid NaN/Inf
    mergedTable.Grade = zeros(height(mergedTable), 1);
    validRows = mergedTable.sum_PointsPossible > 0;
    mergedTable.Grade(validRows) = mergedTable.sum_PointsEarned(validRows) ./ mergedTable.sum_PointsPossible(validRows);
    
    % Calculate the weighted contribution for the Total
    weightedTotal = sum(mergedTable.Grade .* mergedTable.Weight);
    
    % Construct the final output table
    % Select only Category and Grade columns
    gradeTable = mergedTable(:, {'Category', 'Grade'});
    
    % Create the Total row
    totalRow = table(categorical({'Total'}), weightedTotal, 'VariableNames', {'Category', 'Grade'});
    
    % Append the Total row
    gradeTable = [gradeTable; totalRow];

end

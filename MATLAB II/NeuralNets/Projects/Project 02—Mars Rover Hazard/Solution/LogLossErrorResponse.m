% This script visualizes the *gradient* (the derivative, or slope) 
% of the Log Loss cost function.
%
% This plot demonstrates *why* Log Loss is such a powerful "punisher"
% for a model that is confident and wrong.

% --- This file was created with assistance from Gemini. ---

%% 1. Define the "Prediction" range
% We create a vector of possible 'predictions' (probabilities)
% from near-0 to near-1.
% (We use 0.01 and 0.99 to avoid divide-by-zero errors at the edges)
predictions = linspace(0.01, 0.99, 100);

%% 2. Calculate the Gradient for Both Cases

% --- Case 1: The True Label is 1 ("Hazardous") ---
% The cost function is: Cost = -log(predictions)
% The gradient (derivative) is: d(Cost)/d(p) = -1 / predictions
gradient_if_label_is_1 = -1 ./ predictions;

% --- Case 2: The True Label is 0 ("Safe") ---
% The cost function is: Cost = -log(1 - predictions)
% The gradient (derivative) is: d(Cost)/d(p) = 1 / (1 - predictions)
gradient_if_label_is_0 = 1 ./ (1 - predictions);


%% 3. Plot the Gradients
fprintf('Plotting the Log Loss gradients...\n');
figure;
hold on;

% Plot the gradient for when the true label is 1
plot(predictions, gradient_if_label_is_1, 'r', 'LineWidth', 2, ...
     'DisplayName', 'Gradient if True Label is 1 (e.g., "Hazardous")');

% Plot the gradient for when the true label is 0
plot(predictions, gradient_if_label_is_0, 'b', 'LineWidth', 2, ...
     'DisplayName', 'Gradient if True Label is 0 (e.g., "Safe")');

%% 4. Format the Plot
title('Gradient (Slope) of the Log Loss Cost Function');
xlabel('Model''s Prediction (Probability)');
ylabel('Gradient (Steepness of the "Penalty")');
legend('Location', 'best');
grid on;

% We cap the Y-axis to make the plot readable,
% as the gradients go to +/- infinity at 0 and 1.
ylim([-100, 100]);

% Add lines to show the center and the "correct" answers
plot([0.5 0.5], [-100 100], 'k--', 'DisplayName', '50/50 Uncertainty');
plot([1 1], [-100 100], 'r:', 'DisplayName', 'Correct Answer for Label 1');
plot([0 0], [-100 100], 'b:', 'DisplayName', 'Correct Answer for Label 0');

hold off;

fprintf('Plot complete.\n');
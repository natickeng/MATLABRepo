% TESTBENCH FOR runFinancialSimulation
%
% This script serves as a test harness and example for the
% runFinancialSimulation.m function. It defines a standard set of input
% parameters, calls the simulation engine, and plots the results.

% --- 1. Setup Environment ---
clear;
clc;
close all;

fprintf('Starting financial simulation testbench...\n');

% --- 2. Define Input Parameters for a Test Case ---
% We will create a struct named 'params' to hold all the inputs, just
% like the students will need to do from their UI controls.
params.initialSalary = 75000;       % Starting annual salary of $75,000
params.contributionRate = 10;      % Saving 10% of salary per year
params.pctStocks = 60;             % 60% of portfolio in stocks
params.pctBonds = 30;              % 30% of portfolio in bonds
params.pctCash = 10;               % 10% of portfolio in cash

fprintf('Test Parameters:\n');
disp(params);

% --- 3. Run the Simulation Engine ---
% We call the function with our parameters struct. The function must be
% in the same MATLAB directory or path.
try
    portfolio_histories = runFinancialSimulation(params);
    fprintf('Simulation completed successfully.\n');
catch ME
    error('The simulation engine failed to run. Error: %s\n', ME.message);
end

% --- 4. Validate the Output ---
% Good testbenches include checks to ensure the output is as expected.
[num_years, num_sims] = size(portfolio_histories);

% Check 1: The dimensions should be (30 years + 1 initial state) x 100 simulations
expected_rows = 31;
expected_cols = 100;
assert(num_years == expected_rows, 'Output has incorrect number of rows (years).');
assert(num_sims == expected_cols, 'Output has incorrect number of columns (simulations).');

% Check 2: Ensure there are no invalid numbers in the results
assert(~any(isnan(portfolio_histories), 'all'), 'Output contains NaN values.');
assert(~any(isinf(portfolio_histories), 'all'), 'Output contains Inf values.');

fprintf('Output validation passed.\n');

% --- 5. Visualize the Results ---
% A "spaghetti plot" showing all the possible outcomes.

% Convert portfolio values to millions for better readability
portfolio_histories_in_millions = portfolio_histories / 1e6;

figure;
hold on;

% Plot each of the 100 simulation runs
for i = 1:num_sims
    plot(0:num_years-1, portfolio_histories_in_millions(:, i), 'Color', [0.5 0.5 1 0.3]); % Light blue lines
end

% Calculate and plot the median outcome in millions
median_history_in_millions = median(portfolio_histories_in_millions, 2);
plot(0:num_years-1, median_history_in_millions, 'k', 'LineWidth', 2.5); % Thick black line for median

hold off;
grid on;
title('Monte Carlo Simulation of Portfolio Growth (30 Years)');
xlabel('Years');
ylabel('Portfolio Value (Millions of $)');
legend('', 'Median Outcome', 'Location', 'northwest');

% --- UPDATED Y-AXIS FORMATTING ---
% Get the current axes handle
ax = gca;
% Apply the dollar formatting for the new scale (e.g., $12)
ytickformat(ax, '$%.1f');

fprintf('Testbench finished.\n');

% --- This script was generated with the assistance of Gemini. ---


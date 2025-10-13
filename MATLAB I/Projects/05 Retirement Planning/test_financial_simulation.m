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
num_years_to_simulate = 40;
params.initialSalary = 75000;
params.contributionRate = 10;
params.pctStocks = 60;
params.pctBonds = 30;
params.pctCash = 10;
params.startYear = 5; % Example: Start investing in year 5

fprintf('Test Parameters:\n');
disp(params);

% --- 3. Run the Simulation Engine ---
% The function now returns TWO matrices: one for nominal (future) dollars
% and one for real (inflation-adjusted) dollars. We will use the 'real' one.
try
    [~, portfolio_histories_real] = runFinancialSimulation(params, num_years_to_simulate);
    fprintf('Simulation completed successfully.\n');
catch ME
    error('The simulation engine failed to run. Error: %s\n', ME.message);
end

% --- 4. Visualize the Results ---
% A "spaghetti plot" showing all the possible outcomes in real dollars.

% Convert portfolio values to millions for better readability
portfolio_histories_in_millions = portfolio_histories_real / 1e6;

figure;
hold on;

num_rows = size(portfolio_histories_in_millions, 1);

% Plot each of the 100 simulation runs
for i = 1:size(portfolio_histories_in_millions, 2)
    plot(0:num_rows-1, portfolio_histories_in_millions(:, i), 'Color', [0.5 0.5 1 0.3]);
end

% Calculate and plot the median outcome in millions
median_history_in_millions = median(portfolio_histories_in_millions, 2);
plot(0:num_rows-1, median_history_in_millions, 'k', 'LineWidth', 2.5);

hold off;
grid on;
title('Monte Carlo Simulation of Portfolio Growth (40 Years)');
xlabel('Year');
ylabel('Portfolio Value (Inflation-Adjusted Millions of $)');
legend('', 'Median Outcome', 'Location', 'northwest');

ax = gca;
ytickformat(ax, '$%.1f');

fprintf('Testbench finished.\n');

% --- This script was generated with the assistance of Gemini. ---


% TESTBENCH FOR runFinancialSimulation
%
% This script serves as a test harness and example for the
% runFinancialSimulation.m function. It now includes parameters for a
% multi-phase career growth model.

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
params.startYear = 1;

% NEW: Career Growth Parameters
params.highGrowthEndYear = 15; % High growth for the first 15 years
params.slowGrowthEndYear = 30; % Slow growth for the next 15 years
params.highGrowthRate = 3;     % 3% real salary growth per year in high-growth phase
params.slowGrowthRate = 1;     % 1% real salary growth per year in slow-growth phase

fprintf('Test Parameters:\n');
disp(params);

% --- 3. Run the Simulation Engine ---
try
    [~, portfolio_histories_real] = runFinancialSimulation(params, num_years_to_simulate);
    fprintf('Simulation completed successfully.\n');
catch ME
    error('The simulation engine failed to run. Error: %s\n', ME.message);
end

% --- 4. Visualize the Results ---
% Convert portfolio values to millions for better readability
portfolio_histories_in_millions = portfolio_histories_real / 1e6;

figure;
hold on;
num_rows = size(portfolio_histories_in_millions, 1);
years = 0:num_rows-1;

% --- PLOT ALL LINES AT ONCE (EFFICIENT METHOD) ---
% Plot the entire matrix. MATLAB will handle each column as a separate line.
plot(years, portfolio_histories_in_millions);

% --- ALTERNATIVE METHOD: PLOT LINES INDIVIDUALLY (FOR STYLING) ---
% This for-loop method is useful if you want to apply specific styling,
% like semi-transparency, to each of the 100 simulation lines.
%{
for i = 1:size(portfolio_histories_in_millions, 2)
    plot(years, portfolio_histories_in_millions(:, i), 'Color', [0.5 0.5 1 0.3]);
end
%}

% Calculate and plot the median outcome in millions
median_history_in_millions = median(portfolio_histories_in_millions, 2);
% Plot the median line on top, making it thick and black
plot(years, median_history_in_millions, 'k', 'LineWidth', 2.5);

hold off;
grid on;
title('Monte Carlo Simulation of Portfolio Growth (40 Years)');
ylabel('Portfolio Value (Inflation-Adjusted Millions of $)');
xlabel('Year');
legend('', 'Median Outcome', 'Location', 'northwest');

ax = gca;
ytickformat(ax, '$%.1f');

fprintf('Testbench finished.\n');

% --- This script was generated with the assistance of Gemini. ---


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
try
    portfolio_histories_nominal = runFinancialSimulation(params, num_years_to_simulate);
    fprintf('Simulation completed successfully.\n');
catch ME
    error('The simulation engine failed to run. Error: %s\n', ME.message);
end

% --- 4. NEW: Adjust for Inflation to get "Real" Dollars ---
% The simulation returns nominal dollars. To find the real value (in
% today's dollars), we need to discount each year's value by the total
% inflation up to that point.
inflation_rate = 0.025; % Must match the rate in the engine
portfolio_histories_real = zeros(size(portfolio_histories_nominal));

for year_idx = 1:size(portfolio_histories_nominal, 1)
    % The year number is the index minus 1 (since year 0 is the first row)
    year = year_idx - 1;
    portfolio_histories_real(year_idx, :) = portfolio_histories_nominal(year_idx, :) / ((1 + inflation_rate)^year);
end

fprintf('Portfolio values adjusted for inflation.\n');

% --- 5. Visualize the Results ---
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


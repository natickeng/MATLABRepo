% Add the folder containing our simulation engine to the MATLAB path
addpath('retirementRelease');

% This struct holds all the inputs for the simulation engine.
% Note: All percentages and rates are provided as whole numbers (e.g., 10 for 10%).
%       All years are relative to the start of the 40-year simulation.
params = struct();

params.initialSalary = 75000;       % Starting annual salary
params.contributionRate = 10;       % Saving 10% of salary
params.startYear = 1;               % Start investing in Year 1 (immediately)
params.pctStocks = 60;              % 60% of portfolio in stocks
params.pctBonds = 30;               % 30% of portfolio in bonds
params.pctCash = 10;                % 10% of portfolio in cash
params.highGrowthEndYear = 15;      % High-growth career phase ends in Year 15
params.highGrowthRate = 3;          % 3% real salary growth during this phase
params.slowGrowthEndYear = 30;      % Slow-growth career phase ends in Year 30
params.slowGrowthRate = 1;          % 1% real salary growth during this phase


% Call the simulation and get the inflation-adjusted results
[~, real_portfolio_values] = runFinancialSimulation(params, 40);

% --- Plot the Results ---
figure;
hold on;

% Convert to millions for readability
real_portfolio_in_millions = real_portfolio_values / 1e6;
years = 0:40;

% Plot all 100 simulation runs
plot(years, real_portfolio_in_millions, 'Color', [0.5 0.5 1 0.3]);

% Plot the median outcome and get a handle to the plot object
median_plot = plot(years, median(real_portfolio_in_millions, 2), 'k', 'LineWidth', 2.5);

hold off;
grid on;
title('Retirement Simulation (40 Years)');
xlabel('Year');
ylabel('Portfolio Value (Inflation-Adjusted Millions of $)');

% Use the plot handle to correctly label only the median line
legend(median_plot, 'Median Outcome', 'Location', 'northwest');
ax = gca;
ytickformat(ax, '$%.1f');


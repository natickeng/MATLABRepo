function [portfolio_histories_nominal, portfolio_histories_real] = runFinancialSimulation(params, num_years)
%runFinancialSimulation Simulates portfolio growth over a specified period.
%   [nominal, real] = runFinancialSimulation(params, num_years) runs a
%   Monte Carlo simulation for a financial portfolio.
%
%   Inputs:
%       params - A struct with the following fields:
%           .initialSalary, .contributionRate, .pctStocks, .pctBonds,
%           .pctCash, .startYear
%       num_years - The number of years to simulate (e.g., 40).
%
%   Outputs:
%       portfolio_histories_nominal - Matrix of portfolio values in future dollars.
%       portfolio_histories_real    - Matrix of portfolio values adjusted for
%                                     inflation (in today's dollars).

% --- 1. Define Simulation Parameters ---
if nargin < 2
    num_years = 40; % Default to 40 years if not specified
end
if ~isfield(params, 'startYear')
    params.startYear = 1;
end

num_sims = 100;
inflation_rate = 0.025;

% --- 2. Define Financial Model Parameters ---
mean_stock_return = 0.10;
std_dev_stock = 0.18;
mean_bond_return = 0.04;
std_dev_bond = 0.05;
mean_cash_return = inflation_rate;
std_dev_cash = 0.005;

% --- 3. Initialize Variables ---
portfolio_histories_nominal = zeros(num_years + 1, num_sims);

% --- 4. Run the Monte Carlo Simulation for Nominal Values ---
for sim_idx = 1:num_sims
    portfolio_value = 0;
    current_salary = params.initialSalary;
    
    for year = 1:num_years
        portfolio_histories_nominal(year, sim_idx) = portfolio_value;
        
        if year >= params.startYear
            stock_return = normrnd(mean_stock_return, std_dev_stock);
            bond_return = normrnd(mean_bond_return, std_dev_bond);
            cash_return = normrnd(mean_cash_return, std_dev_cash);
            
            portfolio_return = (params.pctStocks/100) * stock_return + ...
                               (params.pctBonds/100) * bond_return + ...
                               (params.pctCash/100) * cash_return;
            
            portfolio_value = portfolio_value * (1 + portfolio_return);
            
            annual_contribution = current_salary * (params.contributionRate / 100);
            portfolio_value = portfolio_value + annual_contribution;
        end
        
        current_salary = current_salary * (1 + inflation_rate);
    end
    portfolio_histories_nominal(num_years + 1, sim_idx) = portfolio_value;
end

% --- 5. NEW: Adjust for Inflation to get "Real" Dollars ---
% Create the inflation-adjusted matrix as a second output.
portfolio_histories_real = zeros(size(portfolio_histories_nominal));
for year_idx = 1:size(portfolio_histories_nominal, 1)
    year = year_idx - 1; % Year 0 corresponds to index 1
    portfolio_histories_real(year_idx, :) = portfolio_histories_nominal(year_idx, :) / ((1 + inflation_rate)^year);
end

% --- This script was generated with the assistance of Gemini. ---
end


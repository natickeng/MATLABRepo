function portfolio_histories = runFinancialSimulation(params, num_years)
%runFinancialSimulation Simulates portfolio growth over a specified period.
%   portfolio_histories = runFinancialSimulation(params, num_years) runs a
%   Monte Carlo simulation for a financial portfolio.
%
%   Inputs:
%       params - A struct with the following fields:
%           .initialSalary      - Starting annual salary
%           .contributionRate   - Percentage of salary to contribute
%           .pctStocks          - Percentage of portfolio in stocks
%           .pctBonds           - Percentage of portfolio in bonds
%           .pctCash            - Percentage of portfolio in cash
%           .startYear          - The year investments begin (e.g., 1, 5, 10)
%       num_years - The number of years to simulate (e.g., 40).
%
%   Output:
%       portfolio_histories - A matrix where each column is one simulation
%                             run and each row is a year.

% --- 1. Define Simulation Parameters ---
if nargin < 2
    num_years = 40; % Default to 40 years if not specified
end
% Set a default start year if it's not provided in the params struct
if ~isfield(params, 'startYear')
    params.startYear = 1;
end

num_sims = 100;                 % Number of Monte Carlo simulations to run
inflation_rate = 0.025;         % 2.5% average annual inflation

% --- 2. Define Financial Model Parameters (Mean and Std Dev) ---
% These represent historical averages for different asset classes.
mean_stock_return = 0.10;       % 10% average annual stock return
std_dev_stock = 0.18;           % 18% standard deviation for stocks

mean_bond_return = 0.04;        % 4% average annual bond return
std_dev_bond = 0.05;            % 5% standard deviation for bonds

% Cash return is tied to inflation
mean_cash_return = inflation_rate;
std_dev_cash = 0.005;           % Very low volatility for cash

% --- 3. Initialize Variables ---
portfolio_histories = zeros(num_years + 1, num_sims);

% --- 4. Run the Monte Carlo Simulation ---
for sim_idx = 1:num_sims
    
    % Reset portfolio for each new simulation run
    portfolio_value = 0;
    current_salary = params.initialSalary; % Reset salary for each sim
    
    for year = 1:num_years
        
        % Store the value at the beginning of the year
        portfolio_histories(year, sim_idx) = portfolio_value;
        
        % --- NEW: Check if it's time to start investing ---
        if year >= params.startYear
            % --- Calculate this year's growth ---
            % Generate random returns for each asset class for the current year
            stock_return = normrnd(mean_stock_return, std_dev_stock);
            bond_return = normrnd(mean_bond_return, std_dev_bond);
            cash_return = normrnd(mean_cash_return, std_dev_cash);
            
            % Calculate the weighted average return for the portfolio
            portfolio_return = (params.pctStocks/100) * stock_return + ...
                               (params.pctBonds/100) * bond_return + ...
                               (params.pctCash/100) * cash_return;
            
            % Update portfolio value with this year's growth
            portfolio_value = portfolio_value * (1 + portfolio_return);
            
            % --- Add this year's contribution ---
            annual_contribution = current_salary * (params.contributionRate / 100);
            portfolio_value = portfolio_value + annual_contribution;
        end
        
        % --- Update salary for next year (happens regardless of investing) ---
        current_salary = current_salary * (1 + inflation_rate);
    end
    
    % Store the final portfolio value after the last year
    portfolio_histories(num_years + 1, sim_idx) = portfolio_value;
end

% --- This script was generated with the assistance of Gemini. ---
end


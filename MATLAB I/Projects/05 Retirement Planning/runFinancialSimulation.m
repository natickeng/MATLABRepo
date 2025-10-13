function portfolio_histories = runFinancialSimulation(params)
% runFinancialSimulation Runs a Monte Carlo simulation for a financial portfolio.
%
%   portfolio_histories = runFinancialSimulation(params) takes a struct
%   'params' with user-defined initial conditions and returns a matrix
%   where each column is one simulated 30-year history of the portfolio's value.
%
%   The params struct must contain:
%   - initialSalary: Starting annual salary.
%   - contributionRate: Percentage of salary to save (e.g., 10 for 10%).
%   - pctStocks: Percentage of portfolio in stocks.
%   - pctBonds: Percentage of portfolio in bonds.
%   - pctCash: Percentage of portfolio in cash.

% --- Financial Model Parameters (Simplified for educational purposes) ---
years_to_simulate = 30;
num_simulations = 100;

% Inflation assumptions
mean_inflation = 0.025; % 2.5% average inflation
inflation_std_dev = 0.01; % Standard deviation of inflation

% Asset class assumptions (annual returns)
% Format: [Mean Return, Standard Deviation]
stock_params = [0.095, 0.18]; % 9.5% mean, 18% std dev
bond_params = [0.04, 0.05]; % 4.0% mean, 5% std dev
% Cash return is modeled as inflation + a small premium/discount
cash_premium_mean = -0.005; % On average, cash returns slightly less than inflation

% --- Simulation Setup ---
portfolio_histories = zeros(years_to_simulate + 1, num_simulations);
contribution_rate = params.contributionRate / 100;
pct_stocks = params.pctStocks / 100;
pct_bonds = params.pctBonds / 100;
pct_cash = params.pctCash / 100;

% --- Run the Monte Carlo Simulation ---
for i = 1:num_simulations
    
    % Reset variables for each simulation run
    portfolio_value = 0;
    current_salary = params.initialSalary;
    history = zeros(years_to_simulate + 1, 1);
    history(1) = portfolio_value;
    
    for year = 1:years_to_simulate
        % 1. Calculate this year's inflation and salary
        inflation = mean_inflation + randn() * inflation_std_dev;
        current_salary = current_salary * (1 + inflation);
        
        % 2. Add this year's contribution to the portfolio
        contribution = current_salary * contribution_rate;
        portfolio_value = portfolio_value + contribution;
        
        % 3. Calculate investment returns for this year
        % Generate random returns for each asset class
        stock_return = stock_params(1) + randn() * stock_params(2);
        bond_return = bond_params(1) + randn() * bond_params(2);
        cash_return = inflation + cash_premium_mean; % Cash tracks inflation
        
        % Calculate weighted average return based on allocation
        total_return = (pct_stocks * stock_return) + ...
                       (pct_bonds * bond_return) + ...
                       (pct_cash * cash_return);
                       
        % 4. Apply return to the portfolio
        portfolio_value = portfolio_value * (1 + total_return);
        
        % Store the value for this year
        history(year + 1) = portfolio_value;
    end
    
    % Store the full history for this simulation run
    portfolio_histories(:, i) = history;
end

end
% --- This function was generated with the assistance of Gemini. ---

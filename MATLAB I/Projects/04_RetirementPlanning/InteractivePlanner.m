params = struct();

      % Start investing in Year 1 (immediately)
params.pctStocks = 60;              % 60% of portfolio in stocks
params.pctBonds = 30;               % 30% of portfolio in bonds
params.pctCash = 10;                % 10% of portfolio in cash
params.highGrowthEndYear = 15;      % High-growth career phase ends in Year 15
params.highGrowthRate = 3;          % 3% real salary growth during this phase
params.slowGrowthEndYear = 30;      % Slow-growth career phase ends in Year 30
params.slowGrowthRate = 1;  

addpath('retirementRelease');
%[text] ## Investment Goals
%[text] How much money do you want to retire with?
goal = 1500000; %[control:editfield:9f43]{"position":[8,15]}
%[text] ## Your investment choices
%[text] Chose the path you expect your career to take and the investements you intent to make.
%[text] ### Initial Salary
params.initialSalary =80000; %[control:slider:39e6]{"position":[23,28]}
%[text] ### Contribution Rate
params.contributionRate =15; %[control:slider:604c]{"position":[26,28]}
%[text] ### Start Investment Year
%[text] What year will you start investing after you've started work?  
params.startYear =30; %[control:slider:060a]{"position":[19,21]}
%[text] ## Investment Strategy
%[text] Use a mixture of stocks, bonds, and savings to create your portfolio.
%%

params.pctStocks = 0;              %[control:slider:663f]{"position":[20,21]}
params.pctBonds = 55;            %[control:slider:8f87]{"position":[19,21]}
params.pctCash = 0;   %[control:slider:5417]{"position":[18,19]}


totalAllocation = params.pctStocks + params.pctBonds + params.pctCash;

if totalAllocation ~= 100 %[output:group:05cc75a9]
    % If the total is not 100, print an error message in red.
    errormsg = sprintf('Error: Total allocation must be 100%%. Current total is %.0f%%.\n', totalAllocation);
    error(errormsg) %[output:7e595af6]
else
    % If the total is correct, print a confirmation message.
    fprintf('Total Allocation: 100%%. Ready to run simulation.\n');
end %[output:group:05cc75a9]
%%

%[text] ## Career Path
%[text] Your career path will likely have three phases:
%[text] 1. High Growth—This happens in the beginning of your career as your new skill make you more valuable quickly.  You will get more raises beyond inflation here.
%[text] 2. Slow Growth—This happens once you've settled in to your career and promotions start coming more slowly. You will get fewer raises beyond inflation.
%[text] 3. Steady State—You have plateaued in your career.  Your raises will match or slightly exceed inflation. \
%[text] ### Number of years in each phase
%[text] Choose the years the High Growth and Slow Growth phases of your career will end.
eraEnds =  [10 20]; %[control:rangeslider:13e4]{"position":[12,19]}
params.highGrowthEndYear = eraEnds(1);
params.slowGrowthEndYear = eraEnds(2);

%[text] ### Salary Growth Rate above inflation
params.highGrowthRate = 5; %[control:slider:386d]{"position":[25,26]}
params.slowGrowthRate = 2; %[control:slider:1c16]{"position":[25,26]}

%[text] ## Run Simulation
%[text] Once you have chosen the paramters, press this button to run the simulation.
  %[control:button:75b6]{"position":[1,2]}

[~, inf_port_values] = runFinancialSimulation(params);
median_portfolio_values = median(inf_port_values,2);
plot(inf_port_values./1e6, 'Color', [0.5 0.5 1 0.3])
hold on
median_chart = plot(median_portfolio_values./1e6, 'LineWidth',2, 'Color','k');
hold off;
grid on;
title('Retirement Simulation (40 Years)');
xlabel('Year');
ylabel('Portfolio Value (Inflation-Adjusted Millions of $)');

% Use the plot handle to correctly label only the median line
legend(median_chart, 'Median Outcome', 'Location', 'northwest');
ax = gca;
ytickformat(ax, '$%.1f');

num_successful = sum(inf_port_values(end, :) > goal);
percentWin = num_successful / size(inf_port_values, 2) * 100
fprintf("Your chances of reaching your goal are %2.1f%%", percentWin )

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
%[control:editfield:9f43]
%   data: {"defaultValue":1.0E+6,"label":"Goal","run":"Nothing","valueType":"Double"}
%---
%[control:slider:39e6]
%   data: {"defaultValue":50000,"label":"Initial Salary","max":200000,"min":50000,"run":"Nothing","runOn":"ValueChanging","step":10000}
%---
%[control:slider:604c]
%   data: {"defaultValue":0,"label":"Contribution Rate (%)","max":100,"min":0,"run":"Nothing","runOn":"ValueChanging","step":5}
%---
%[control:slider:060a]
%   data: {"defaultValue":1,"label":"Start Year","max":40,"min":1,"run":"Nothing","runOn":"ValueChanging","step":1}
%---
%[control:slider:663f]
%   data: {"defaultValue":60,"label":"Stock %","max":100,"min":0,"run":"Section","runOn":"ValueChanging","step":5}
%---
%[control:slider:8f87]
%   data: {"defaultValue":0,"label":"Bond %","max":100,"min":0,"run":"Section","runOn":"ValueChanging","step":5}
%---
%[control:slider:5417]
%   data: {"defaultValue":10,"label":"Cash %","max":100,"min":0,"run":"Section","runOn":"ValueChanging","step":5}
%---
%[control:rangeslider:13e4]
%   data: {"defaultValue":"[10 20]","label":"Career Path","max":40,"min":1,"run":"Nothing","runOn":"ValueChanging","step":1}
%---
%[control:slider:386d]
%   data: {"defaultValue":2,"label":"HighGrowthOverInfl","max":5,"min":1,"run":"Nothing","runOn":"ValueChanging","step":1}
%---
%[control:slider:1c16]
%   data: {"defaultValue":1,"label":"LowGrowthOverInfl","max":5,"min":1,"run":"Nothing","runOn":"ValueChanging","step":1}
%---
%[control:button:75b6]
%   data: {"label":"Run","run":"AllSections"}
%---
%[output:7e595af6]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Error: Total allocation must be 100%. Current total is 55%."}}
%---

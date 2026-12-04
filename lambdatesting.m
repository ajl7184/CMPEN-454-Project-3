
% Set up dataset directory
projectRoot = fileparts(mfilename('fullpath'));
dirstring = fullfile("DataSets","AAnts");

% Set testing parameters
lambdaValues = [10, 30, 60];
alpha = 0.05;
gamma = 20;

% Determine number of input frames
imageFiles = dir(fullfile(dirstring, 'f*.jpg'));
maxframenum = numel(imageFiles);

% Create directory for lambda experiments
resultsDir = fullfile(projectRoot, 'lambda_testing_results');

if ~exist(resultsDir, 'dir')
    mkdir(resultsDir);
end

% Run proj3main for each lambda
for i = 1:length(lambdaValues)

    lambda = lambdaValues(i);

    % Run all four algorithms
    proj3main(dirstring, maxframenum, lambda, alpha, gamma);

    % Move generated output into a lambda-specific folder
    outputDir = fullfile(dirstring, 'output');
    lambdaOutputDir = fullfile(resultsDir, ...
        sprintf('lambda_%d', lambda));

    if exist(lambdaOutputDir, 'dir')
        rmdir(lambdaOutputDir, 's');
    end

    movefile(outputDir, lambdaOutputDir);

end

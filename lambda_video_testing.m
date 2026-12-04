projectRoot = fileparts(mfilename('fullpath'));

resultsDir = fullfile(projectRoot, 'lambda_testing_results');

lambdaValues = [10, 30, 60];

%loop through and create videos from each lambda values' testing using make
%video function
for i = 1:length(lambdaValues)

    lambda = lambdaValues(i);

    outputDir = fullfile(resultsDir, sprintf('lambda_%d', lambda));

    videoName = fullfile(resultsDir, ...
        sprintf('lambda_%d.mp4', lambda));

    makeVideo(outputDir, videoName, 15);

end
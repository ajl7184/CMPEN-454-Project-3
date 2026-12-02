function proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)

    % Read the first image and convert it to grayscale
    firstFrame = imread(fullfile(dirstring, 'f0001.jpg'));
    firstFrame = rgb2gray(firstFrame);
    firstFrame = double(firstFrame);

    % Initialize the background frames
    backgroundFrame = firstFrame;
    previousFrame = firstFrame;
    adaptiveBackground = firstFrame;
    persistentPreviousFrame = firstFrame;

    % Initializing the motion history
    motionHistory = zeros(size(firstFrame));

    % Creating the output directory
    outputDir = fullfile(dirstring, 'output');

    if ~exist(outputDir, 'dir')
        mkdir(outputDir);
    end

    % Processing each frame
    for t = 1:maxframenum

        % Generate the input filename
        filename = sprintf('f%04d.jpg', t);

        % Reading and converting the current frame
        currentFrame = imread(fullfile(dirstring, filename));
        currentFrame = rgb2gray(currentFrame);
        currentFrame = double(currentFrame);

        % Simple Background Subtraction
        simpleBG = simpleBackgroundSubtraction(currentFrame, backgroundFrame, abs_diff_threshold);

        % Simple Frame Differencing
        simpleFD = simpleFrameDifferencing(currentFrame, previousFrame, abs_diff_threshold);

        % Adaptive Background Subtraction
        [adaptiveBG, adaptiveBackground] = AdaptiveBackgroundSubtraction(currentFrame, adaptiveBackground, abs_diff_threshold, alpha_parameter);

        % Persistent Frame Differencing
        motionHistory = persistentFrameDifferencing(currentFrame, persistentPreviousFrame, motionHistory, abs_diff_threshold, gamma_parameter);

        % Updating the previous frames
        previousFrame = currentFrame;
        persistentPreviousFrame = currentFrame;

        % Combining the four output images
        outimage = [double(simpleBG) double(simpleFD); double(adaptiveBG) motionHistory/255];

        % Saving the output image
        outputFilename = sprintf('out%04d.png', t);
        imwrite(outimage, fullfile(outputDir, outputFilename));

    end

end
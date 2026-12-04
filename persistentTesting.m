% persistentTesting.m
% Test script for persistentFrameDifferencing.m 

% setting stuff
dirstring = fullfile("DataSets","ADeerBackyard"); % relative path now
threshold = 30; % lambda
if ~exist('gamma', 'var'), gamma = 20; end % set gamma in the Command Window to override % try 10, 50, 255 for the report
numFrames = 580; % how many frames to process
saveFrames = [570 575 580]; % frames to save as PNGs
outputFolder = "gamma_testing"; % saved PNGs go here instead of main
% create the output folder if it doesn't exist yet
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end
[~, datasetName] = fileparts(dirstring);

% files
imageFiles = dir(fullfile(dirstring, '*.jpg'));
imageFiles = sort({imageFiles.name});
numFrames = min(numFrames, numel(imageFiles));

% read in
previousFrame = readGrey(fullfile(dirstring, imageFiles{1}));
history = zeros(size(previousFrame)); % H starts at all zeros
history255 = zeros(size(previousFrame)); % separate history for the gamma = 255 check
check255Passed = true;

for frameIndex = 2:numFrames
    currentFrame = readGrey(fullfile(dirstring, imageFiles{frameIndex}));

    history = persistentFrameDifferencing(currentFrame, previousFrame, history, threshold, gamma); % testing

    simpleMask = simpleFrameDifferencing(currentFrame, previousFrame, threshold); % simple as control

    % gamma=255 check; should match simple
    history255 = persistentFrameDifferencing(currentFrame, previousFrame, history255, threshold, 255);
    if ~isequal(history255, 255 * double(simpleMask))
        check255Passed = false;
    end

    % show simple FD (left) next to persistent FD (right), both in 0-1 range
    imshow([double(simpleMask) history / 255]);
    title(sprintf('Frame %d   |   left: simple FD   right: persistent FD (gamma = %g)', frameIndex, gamma));
    drawnow;

    % save selected frames for the report
    if ismember(frameIndex, saveFrames)
        imwrite(history / 255, fullfile(outputFolder, sprintf('%s_gamma%g_frame%04d.png', datasetName, gamma, frameIndex)));
    end

    previousFrame = currentFrame; % current frame becomes I(t-1) for the next loop
end

if check255Passed
    disp('PASS: gamma = 255 matches simple frame differencing on every frame');
else
    disp('FAIL: gamma = 255 does NOT match simple frame differencing');
end

% helper to convert to gs
function grey = readGrey(filename)
    img = imread(filename);
    if size(img, 3) == 3
        img = rgb2gray(img);
    end
    grey = double(img);
end

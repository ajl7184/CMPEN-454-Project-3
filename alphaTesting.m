dirstring = "C:\Users\smanr\Downloads\CMPEN-454-Project-3\DataSets\AVirat";
alpha_testing_results = "C:\Users\smanr\Downloads\CMPEN-454-Project-3\alpha_testing_results";
threshold = 30;
alpha  = 1;
imageFiles = dir(fullfile(dirstring, '*.jpg'));
imageFiles = sort({imageFiles.name});
backgroundImage = double(rgb2gray(imread(fullfile(dirstring, imageFiles{1}))));
framelist = [100, 110, 120, 130, 140, 150];
for frameIndex = 2:150
    currentImage = double(rgb2gray(imread(fullfile(dirstring, imageFiles{frameIndex}))));
    [foregroundMask, backgroundImage] = AdaptiveBackgroundSubtraction(currentImage, backgroundImage, threshold, alpha);

    if(ismember(frameIndex, framelist))
        name = sprintf('alpha%.2f_frame%04d.png', alpha, frameIndex);
        fullPath = fullfile(alpha_testing_results, name );
        imwrite(foregroundMask, fullPath);
    end

    imshow(foregroundMask);
    drawnow;
end


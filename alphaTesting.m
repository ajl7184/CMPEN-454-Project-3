dirstring = "C:\Users\smanr\Downloads\CMPEN-454-Project-3\DataSets\AVirat";
threshold = 30;
alpha  = 0.05;
imageFiles = dir(fullfile(dirstring, '*.jpg'));
imageFiles = sort({imageFiles.name});
backgroundImage = double(rgb2gray(imread(fullfile(dirstring, imageFiles{1}))));
framelist = 1:100;
for frameIndex = 2:100
    currentImage = double(rgb2gray(imread(fullfile(dirstring, imageFiles{frameIndex}))));
    [foregroundMask, backgroundImage] = AdaptiveBackgroundSubtraction(currentImage, backgroundImage, threshold, alpha);

    if(ismember(frameIndex, framelist))
        name = sprintf('alpha%.2f_frame%04d.png', alpha, frameIndex);
        imwrite(foregroundMask, name);
    end

    imshow(foregroundMask);
    drawnow;
end


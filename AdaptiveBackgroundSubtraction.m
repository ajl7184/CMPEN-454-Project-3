function [motionMask,updatedBackground] = AdaptiveBackgroundSubtraction(currentFrame,previousBackground, threshold, alpha)
% AdaptiveBackgroundSubtraction take the current image and blends it with a
% background model with a parameter alpha. It has 4 inputs, and two outputs

arguments (Input)
    currentFrame
    previousBackground
    threshold
    alpha
end

arguments (Output)
    motionMask
    updatedBackground
end

difference = abs(currentFrame - previousBackground); %get the difference of the frames

motionMask = difference > threshold; % compare the difference and the threshold and store result in motionMask

newBackground = alpha * currentFrame + (1 - alpha) * previousBackground; %adaptive background equation

updatedBackground = newBackground; %update the background

end
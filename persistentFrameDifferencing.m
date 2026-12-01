function [updatedHistory] = persistentFrameDifferencing(currentFrame, previousFrame, previousHistory, threshold, gamma)
% Persistent Frame Differencing detects motion the same way as simple frame differencing but keeps a "motion history" image 
%   moving objects leave a fading trail behind them.
% Pixels whose intensity changed by more than the threshold are set to 255 in history image
% All other pixels keep their previous history value, reduced by gamma each frame <0)
%   so old motion fades out over time.
% A trail lasts roughly 255/gamma frames
%   With gamma = 255, the output is the same as simple frame differencing 0-255

arguments (Input)
    currentFrame % curr greyscale frame I(t) as touble 
    previousFrame % prev gs frame I(t-1) double
    previousHistory % motion history image H(t-1), 0-255; start as zeros before first frame
    threshold % lambda intensity diff 0-255
    gamma % linear decay amt subtracted each frame 0-255
end

arguments (Output)
    updatedHistory % motion history image H(t) 0-255; divide by 255 before putting into quad image
end

% motion mask M(t), same as simple frame differencing
difference = abs(currentFrame - previousFrame);
motionMask = difference > threshold;

% decay the old history by gamma, clamped at 0
decayedHistory = max(previousHistory - gamma, 0);

% pixels that moved this frame become 255; others keep the decayed value
updatedHistory = max(255 * motionMask, decayedHistory);

end

function makeVideo(outputDir, videoName, frameRate)
% makeVideo combines the numbered out png frames in outputDir into an mp4
files = dir(fullfile(outputDir, 'out*.png'));
names = sort({files.name});
v = VideoWriter(videoName, 'MPEG-4');
v.FrameRate = frameRate;
open(v);
for k = 1:numel(names)
    writeVideo(v, imread(fullfile(outputDir, names{k})));
end
close(v);
end
function [enhancedGreen, original] = preprocessFundus(I)
%PREPROCESSFUNDUS Extract and enhance the green channel.
% Green-channel contrast often makes retinal vessels easier to inspect.
% This operation does not identify disease.

original = I;
I = im2uint8(I);

if ndims(I) == 3 && size(I,3) >= 3
    green = I(:,:,2);
    % Use the RGB image for the saved original display.
    original = I(:,:,1:3);
else
    green = I;
    original = I;
end

green = im2uint8(green);
enhancedGreen = adapthisteq(green, ...
    'ClipLimit', 0.01, ...
    'NumTiles', [8 8]);

enhancedGreen = medfilt2(enhancedGreen, [3 3]);
end

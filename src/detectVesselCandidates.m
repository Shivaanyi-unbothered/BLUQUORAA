function vesselMask = detectVesselCandidates(enhancedGreen)
%DETECTVESSELCANDIDATES Create an exploratory vessel-candidate map.
% Uses a morphological bottom-hat transform to highlight dark,
% elongated structures. This is not a validated vessel segmentation model.

G = im2double(enhancedGreen);
se = strel('disk', 8, 0);
darkStructures = imbothat(G, se);

% Normalize for visualization and apply an automatically selected threshold.
darkStructures = mat2gray(darkStructures);
level = graythresh(darkStructures);
vesselMask = imbinarize(darkStructures, level);

% Remove tiny isolated responses for a cleaner exploratory display.
vesselMask = bwareaopen(vesselMask, 8);
end

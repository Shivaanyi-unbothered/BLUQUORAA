function results = analyzeFundus(I)
%ANALYZEFUNDUS Assess, preprocess, and visualize a fundus image.

if isempty(I) || ndims(I) < 2
    error('BLUQUORA:InvalidImage', 'Input must be a non-empty image.');
end

quality = assessImageQuality(I);
[enhancedGreen, original] = preprocessFundus(I);
vesselCandidates = detectVesselCandidates(enhancedGreen);

results = struct();
results.original = original;
results.quality = quality;
results.enhancedGreen = enhancedGreen;
results.vesselCandidates = vesselCandidates;
end

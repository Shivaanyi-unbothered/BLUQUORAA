function quality = assessImageQuality(I)
%ASSESSIMAGEQUALITY Compute simple, non-clinical image quality indicators.
% Thresholds are generic placeholders and should be calibrated on a
% representative, labelled dataset before research evaluation.

G = toGrayDouble(I);

quality.brightness = mean(G(:));
quality.contrast = std(G(:));

lap = imfilter(G, fspecial('laplacian', 0), 'replicate');
quality.sharpness = var(lap(:));

% Conservative heuristic flags only; not a validated quality classifier.
if quality.brightness < 0.12 || quality.brightness > 0.88 || ...
        quality.contrast < 0.06 || quality.sharpness < 1e-5
    quality.flag = "REVIEW_IMAGE";
else
    quality.flag = "BASIC_CHECK_PASSED";
end
end

function G = toGrayDouble(I)
I = im2double(I);
if ndims(I) == 3
    G = rgb2gray(I(:,:,1:min(3,size(I,3))));
else
    G = I;
end
end

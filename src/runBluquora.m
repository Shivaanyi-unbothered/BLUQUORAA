function results = runBluquora(imagePath)
%RUNBLUQUORA Run the complete BLUQUORA image-processing workflow.
% This is a research/educational prototype, not a diagnostic tool.

arguments
    imagePath (1,1) string
end

if ~isfile(imagePath)
    error('BLUQUORA:FileNotFound', 'Image file not found: %s', imagePath);
end

I = imread(imagePath);
results = analyzeFundus(I);

projectRoot = fileparts(fileparts(mfilename('fullpath')));
resultsRoot = fullfile(projectRoot, 'results');
if ~isfolder(resultsRoot)
    mkdir(resultsRoot);
end

timeTag = string(datetime('now', 'Format', 'yyyyMMdd_HHmmss'));
outputFolder = fullfile(resultsRoot, "run_" + timeTag);
mkdir(outputFolder);

imwrite(results.original, fullfile(outputFolder, 'original.png'));
imwrite(results.enhancedGreen, fullfile(outputFolder, 'enhanced_green.png'));
imwrite(results.vesselCandidates, fullfile(outputFolder, 'vessel_candidates.png'));

reportPath = fullfile(outputFolder, 'quality_report.txt');
fid = fopen(reportPath, 'w');
if fid < 0
    warning('Could not write quality report.');
else
    cleanup = onCleanup(@() fclose(fid));
    fprintf(fid, 'BLUQUORA - Image Quality Report\n');
    fprintf(fid, 'Generated: %s\n\n', char(datetime('now')));
    fprintf(fid, 'Brightness (mean grayscale): %.4f\n', results.quality.brightness);
    fprintf(fid, 'Contrast (grayscale standard deviation): %.4f\n', results.quality.contrast);
    fprintf(fid, 'Sharpness (variance of Laplacian): %.4f\n', results.quality.sharpness);
    fprintf(fid, 'Quality flag: %s\n', results.quality.flag);
    fprintf(fid, '\nNote: These are simple image indicators, not a validated clinical quality score.\n');
    fprintf(fid, 'This software does not diagnose diabetic retinopathy.\n');
end

results.outputFolder = outputFolder;

figure('Name', 'BLUQUORA - Processing Overview', 'Color', 'w');
tiledlayout(1,3, 'Padding', 'compact', 'TileSpacing', 'compact');
nexttile; imshow(results.original); title('Original image');
nexttile; imshow(results.enhancedGreen, []); title('Enhanced green channel');
nexttile; imshow(results.vesselCandidates, []); title('Vessel candidates (exploratory)');
end

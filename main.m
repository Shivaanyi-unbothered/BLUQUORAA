% BLUQUORA - MATLAB retinal image processing prototype
% Run this script from the BLUQUORA project root folder.

clear; clc; close all;

projectRoot = fileparts(mfilename('fullpath'));
addpath(fullfile(projectRoot, 'src'));

[fileName, folderName] = uigetfile( ...
    {'*.jpg;*.jpeg;*.png;*.tif;*.tiff;*.bmp', 'Fundus images'}, ...
    'Select a retinal fundus image');

if isequal(fileName, 0)
    disp('No image selected. BLUQUORA was not run.');
    return;
end

imagePath = fullfile(folderName, fileName);
results = runBluquora(imagePath);

fprintf('\nBLUQUORA processing completed.\n');
fprintf('Results saved in: %s\n', results.outputFolder);
disp(results.quality);

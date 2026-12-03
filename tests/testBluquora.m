function testBluquora()
%TESTBLUQUORA Basic smoke test using a synthetic RGB image.
% Run from the project root after adding src and tests to the MATLAB path.

addpath(fullfile(fileparts(fileparts(mfilename('fullpath'))), 'src'));

% Synthetic image for checking that functions execute; not clinical data.
I = uint8(ones(256,256,3) * 150);
I(:,:,2) = uint8(120);
I(80:180, 125:130, :) = 40;

q = assessImageQuality(I);
[enhanced, original] = preprocessFundus(I);
vessels = detectVesselCandidates(enhanced);
analysis = analyzeFundus(I);

assert(isfield(q, 'brightness'));
assert(isequal(size(enhanced), [256 256]));
assert(isequal(size(original), [256 256 3]));
assert(isequal(size(vessels), [256 256]));
assert(isfield(analysis, 'quality'));

disp('BLUQUORA smoke test passed.');
end

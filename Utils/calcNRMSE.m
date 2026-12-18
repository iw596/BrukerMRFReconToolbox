function nrmse = calcNRMSE(ref, test, mask)
%CALCNRMSE Calculate normalized RMSE (%) between reference and test maps.
%
% Inputs:
%   ref  - Reference (fully sampled) image
%   test - Reconstructed/undersampled image
%   mask - Logical mask defining voxels to include
%
% Output:
%   nrmse - NRMSE expressed as a percentage

    % Ensure mask is logical
    mask = mask ~= 0;

    % Extract voxels inside mask
    ref  = ref(mask);
    test = test(mask);

    % Remove NaN values if present
    valid = ~(isnan(ref) | isnan(test));

    ref  = ref(valid);
    test = test(valid);

    % Calculate NRMSE (%)
    nrmse = 100 * norm(ref - test) / norm(ref);

end
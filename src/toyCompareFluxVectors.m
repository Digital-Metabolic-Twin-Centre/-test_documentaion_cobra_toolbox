function [difference, summary] = toyCompareFluxVectors(referenceFlux, testFlux, tolerance)
% Compares two flux vectors and summarizes their differences.
%
% Args:
%     referenceFlux (numeric vector): Baseline flux values to compare against.
%     testFlux (numeric vector): Flux values to test, must match referenceFlux in size.
%     tolerance (double, optional): Threshold above which a flux is considered changed (default 1e-6).
%
% Returns:
%     difference (numeric vector): Element-wise difference (testFlux - referenceFlux).
%     summary (struct): Contains maxAbsDifference, meanAbsDifference, changedFluxBool, nChangedFluxes, and tolerance.

if nargin < 3 || isempty(tolerance)
    tolerance = 1e-6;
end

if numel(referenceFlux) ~= numel(testFlux)
    error('toyCompareFluxVectors:sizeMismatch', ...
        'Flux vectors must have the same number of entries.');
end

difference = testFlux(:) - referenceFlux(:);
absDifference = abs(difference);

summary = struct();
summary.maxAbsDifference = max(absDifference);
summary.meanAbsDifference = mean(absDifference);
summary.changedFluxBool = absDifference > tolerance;
summary.nChangedFluxes = nnz(summary.changedFluxBool);
summary.tolerance = tolerance;

end


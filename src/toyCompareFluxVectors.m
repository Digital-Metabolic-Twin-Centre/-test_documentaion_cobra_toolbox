function [difference, summary] = toyCompareFluxVectors(referenceFlux, testFlux, tolerance)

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


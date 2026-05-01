function summary = toyFluxSummary(model, fluxVector, threshold)

if nargin < 3 || isempty(threshold)
    threshold = 1e-9;
end

toyCheckModelFields(model, {'rxns'});

if numel(fluxVector) ~= numel(model.rxns)
    error('toyFluxSummary:sizeMismatch', ...
        'The flux vector must have one entry per reaction.');
end

activeFluxBool = abs(fluxVector(:)) > threshold;

summary = struct();
summary.nRxns = numel(model.rxns);
summary.nActiveRxns = nnz(activeFluxBool);
summary.totalAbsoluteFlux = sum(abs(fluxVector(:)));
summary.maxFlux = max(fluxVector(:));
summary.minFlux = min(fluxVector(:));
summary.activeRxns = model.rxns(activeFluxBool);

end


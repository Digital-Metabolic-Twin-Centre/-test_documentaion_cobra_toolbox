function report = toyMassBalanceReport(model, fluxVector, tolerance)

if nargin < 3 || isempty(tolerance)
    tolerance = 1e-7;
end

toyCheckModelFields(model, {'S', 'mets'});

if numel(fluxVector) ~= size(model.S, 2)
    error('toyMassBalanceReport:sizeMismatch', ...
        'The flux vector must have one entry per reaction.');
end

residual = model.S * fluxVector(:);
unbalancedMetBool = abs(residual) > tolerance;

report = table(model.mets(:), residual(:), unbalancedMetBool(:), ...
    'VariableNames', {'metID', 'massBalanceResidual', 'unbalancedMetBool'});

end


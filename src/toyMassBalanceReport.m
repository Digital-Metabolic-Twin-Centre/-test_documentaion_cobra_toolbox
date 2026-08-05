function report = toyMassBalanceReport(model, fluxVector, tolerance)
% Computes the mass balance residual for each metabolite given a flux vector and flags those exceeding a tolerance.
% Args:
%   model (struct): Metabolic model with fields 'S' (stoichiometric matrix) and 'mets' (metabolite IDs).
%   fluxVector (double): Vector of reaction fluxes, one entry per reaction (column of S).
%   tolerance (double, optional): Threshold for flagging imbalance; defaults to 1e-7.
% Returns:
%   report (table): Table with metID, massBalanceResidual, and unbalancedMetBool for each metabolite.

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


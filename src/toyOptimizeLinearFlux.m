function solution = toyOptimizeLinearFlux(model, osenseStr)
% Computes an optimal linear flux distribution for a toy metabolic model by setting each flux to its bound (upper or lower) based on the sign of its objective coefficient and the optimization sense.
%
% Args:
%     model (struct): Toy model structure with fields 'lb', 'ub', 'c', 'rxns'.
%     osenseStr (char, optional): Objective sense, 'max' or 'min' (default: 'max').
%
% Returns:
%     solution (struct): Contains flux vector 'v', objective value 'f', status 'stat', 'origStat', and 'solver' fields.

if nargin < 2 || isempty(osenseStr)
    osenseStr = 'max';
end

toyCheckModelFields(model, {'lb', 'ub', 'c', 'rxns'});

c = model.c(:);
lb = model.lb(:);
ub = model.ub(:);
flux = zeros(size(c));

switch lower(osenseStr)
    case 'max'
        flux(c > 0) = ub(c > 0);
        flux(c < 0) = lb(c < 0);
    case 'min'
        flux(c > 0) = lb(c > 0);
        flux(c < 0) = ub(c < 0);
    otherwise
        error('toyOptimizeLinearFlux:invalidObjectiveSense', ...
            'Objective sense must be either "max" or "min".');
end

solution = struct();
solution.v = flux;
solution.f = c' * flux;
solution.stat = 1;
solution.origStat = 'toy-optimal';
solution.solver = 'toyOptimizeLinearFlux';

end


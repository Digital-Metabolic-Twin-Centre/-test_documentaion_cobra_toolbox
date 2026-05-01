function solution = toyOptimizeLinearFlux(model, osenseStr)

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


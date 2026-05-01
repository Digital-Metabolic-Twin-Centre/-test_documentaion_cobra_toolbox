function missingFields = toyCheckModelFields(model, requiredFields)

if nargin < 2 || isempty(requiredFields)
    requiredFields = {'S', 'rxns', 'mets', 'lb', 'ub', 'c'};
end

if ischar(requiredFields)
    requiredFields = {requiredFields};
end

isMissing = false(numel(requiredFields), 1);

for i = 1:numel(requiredFields)
    isMissing(i) = ~isfield(model, requiredFields{i});
end

missingFields = requiredFields(isMissing);

if ~isempty(missingFields)
    error('toyCheckModelFields:missingFields', ...
        'The model is missing required fields: %s', strjoin(missingFields, ', '));
end

end


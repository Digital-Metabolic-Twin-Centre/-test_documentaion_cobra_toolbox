function missingFields = toyCheckModelFields(model, requiredFields)
% Checks a metabolic model struct for required fields and errors if any are missing.
%
% Args:
%   model (struct): Metabolic model to validate.
%   requiredFields (cell array of char | char, optional): Field names to check; defaults to {'S','rxns','mets','lb','ub','c'}.
%
% Returns:
%   missingFields (cell array of char): Names of required fields absent from model.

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


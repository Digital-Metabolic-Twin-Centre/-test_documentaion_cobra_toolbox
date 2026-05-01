function model = toyAddReaction(model, rxnID, stoichVector, lb, ub, objectiveCoeff)

if nargin < 4 || isempty(lb)
    lb = 0;
end

if nargin < 5 || isempty(ub)
    ub = 1000;
end

if nargin < 6 || isempty(objectiveCoeff)
    objectiveCoeff = 0;
end

toyCheckModelFields(model, {'S', 'rxns', 'mets', 'lb', 'ub', 'c'});

if numel(stoichVector) ~= numel(model.mets)
    error('toyAddReaction:invalidStoichiometry', ...
        'The stoichiometric vector must have one entry per metabolite.');
end

if ismember(rxnID, model.rxns)
    error('toyAddReaction:duplicateReaction', ...
        'Reaction "%s" already exists in the model.', rxnID);
end

model.S(:, end + 1) = stoichVector(:);
model.rxns{end + 1, 1} = rxnID;
model.lb(end + 1, 1) = lb;
model.ub(end + 1, 1) = ub;
model.c(end + 1, 1) = objectiveCoeff;

if isfield(model, 'rxnNames')
    model.rxnNames{end + 1, 1} = rxnID;
end

end

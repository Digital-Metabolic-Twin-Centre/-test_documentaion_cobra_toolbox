function modelOut = toySetObjective(model, objectiveRxns, objectiveWeights)
% TOYSETOBJECTIVE Sets the objective function coefficients for specified reactions in a model.
%   Zeroes out the existing objective vector and assigns weights to the given reactions.
%
%   Args:
%       model (struct): Model structure containing fields 'rxns' and 'c'.
%       objectiveRxns (char|cell): Reaction ID or cell array of reaction IDs to set as objective.
%       objectiveWeights (double, optional): Weight(s) for each objective reaction; defaults to 1 for each.
%
%   Returns:
%       modelOut (struct): Copy of model with updated objective vector 'c'.

toyCheckModelFields(model, {'rxns', 'c'});

if ischar(objectiveRxns)
    objectiveRxns = {objectiveRxns};
end

if nargin < 3 || isempty(objectiveWeights)
    objectiveWeights = ones(numel(objectiveRxns), 1);
end

if numel(objectiveWeights) ~= numel(objectiveRxns)
    error('toySetObjective:weightMismatch', ...
        'The number of objective weights must match the number of reactions.');
end

modelOut = model;
modelOut.c(:) = 0;

for i = 1:numel(objectiveRxns)
    rxnIndex = find(strcmp(model.rxns, objectiveRxns{i}), 1);
    if isempty(rxnIndex)
        error('toySetObjective:unknownReaction', ...
            'Reaction "%s" is not present in the model.', objectiveRxns{i});
    end
    modelOut.c(rxnIndex) = objectiveWeights(i);
end

end


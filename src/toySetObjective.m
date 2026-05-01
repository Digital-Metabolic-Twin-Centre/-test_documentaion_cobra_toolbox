function modelOut = toySetObjective(model, objectiveRxns, objectiveWeights)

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


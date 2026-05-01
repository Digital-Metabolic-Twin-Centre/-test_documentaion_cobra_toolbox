function [modelOut, removedRxnBool] = toyRemoveReaction(model, rxnList)

toyCheckModelFields(model, {'S', 'rxns', 'lb', 'ub', 'c'});

if ischar(rxnList)
    rxnList = {rxnList};
end

removedRxnBool = ismember(model.rxns, rxnList);
keepRxnBool = ~removedRxnBool;

modelOut = model;
modelOut.S = model.S(:, keepRxnBool);
modelOut.rxns = model.rxns(keepRxnBool);
modelOut.lb = model.lb(keepRxnBool);
modelOut.ub = model.ub(keepRxnBool);
modelOut.c = model.c(keepRxnBool);

if isfield(modelOut, 'rxnNames')
    modelOut.rxnNames = modelOut.rxnNames(keepRxnBool);
end

if isfield(modelOut, 'rules')
    modelOut.rules = modelOut.rules(keepRxnBool);
end

if isfield(modelOut, 'grRules')
    modelOut.grRules = modelOut.grRules(keepRxnBool);
end

end


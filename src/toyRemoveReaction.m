function [modelOut, removedRxnBool] = toyRemoveReaction(model, rxnList)
% Removes specified reactions from a metabolic model, filtering associated fields accordingly.
%
% Args:
%     model (struct): Metabolic model with fields S, rxns, lb, ub, c (and optionally rxnNames, rules, grRules).
%     rxnList (char|cell): Reaction ID or cell array of reaction IDs to remove.
%
% Returns:
%     modelOut (struct): Model with specified reactions removed.
%     removedRxnBool (logical): Logical vector indicating removed reactions.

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


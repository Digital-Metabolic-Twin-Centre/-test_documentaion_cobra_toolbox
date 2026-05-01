function [modelOut, knockedOutRxnBool] = toyKnockoutReaction(model, rxnList)

toyCheckModelFields(model, {'rxns', 'lb', 'ub'});

if ischar(rxnList)
    rxnList = {rxnList};
end

knockedOutRxnBool = ismember(model.rxns, rxnList);

if ~any(knockedOutRxnBool)
    warning('toyKnockoutReaction:noMatches', ...
        'No reactions matched the requested knockout list.');
end

modelOut = model;
modelOut.lb(knockedOutRxnBool) = 0;
modelOut.ub(knockedOutRxnBool) = 0;

end


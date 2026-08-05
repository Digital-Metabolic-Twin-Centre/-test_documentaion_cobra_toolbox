function [modelOut, knockedOutRxnBool] = toyKnockoutReaction(model, rxnList)
% Sets lower and upper bounds to zero for reactions matching the given list, effectively knocking them out.
%
% Args:
%   model (struct): Metabolic model with fields 'rxns', 'lb', 'ub'.
%   rxnList (char|cell): Reaction ID(s) to knock out.
%
% Returns:
%   modelOut (struct): Model with knocked-out reaction bounds set to zero.
%   knockedOutRxnBool (logical): Vector indicating which reactions were knocked out.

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


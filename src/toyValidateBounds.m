function [isValid, invalidRxns] = toyValidateBounds(model)
% Validates that lower bounds do not exceed upper bounds for all reactions in a metabolic model.
%
% Args:
%     model (struct): Metabolic model structure containing fields 'rxns' (cell array of reaction IDs), 'lb' (lower bounds), and 'ub' (upper bounds).
%
% Returns:
%     isValid (logical): True if all reaction bounds are valid (lb <= ub), false otherwise.
%     invalidRxns (cell array): IDs of reactions where lb exceeds ub.

toyCheckModelFields(model, {'rxns', 'lb', 'ub'});

invalidRxnBool = model.lb(:) > model.ub(:);
invalidRxns = model.rxns(invalidRxnBool);
isValid = ~any(invalidRxnBool);

end


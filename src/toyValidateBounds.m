function [isValid, invalidRxns] = toyValidateBounds(model)

toyCheckModelFields(model, {'rxns', 'lb', 'ub'});

invalidRxnBool = model.lb(:) > model.ub(:);
invalidRxns = model.rxns(invalidRxnBool);
isValid = ~any(invalidRxnBool);

end


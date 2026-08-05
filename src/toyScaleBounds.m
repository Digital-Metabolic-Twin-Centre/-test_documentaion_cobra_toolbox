function modelOut = toyScaleBounds(model, scaleFactor, rxnList)
% Scales the lower and upper bounds of specified reactions in a metabolic model by a given factor.
%
% Args:
%     model (struct): Metabolic model containing fields 'rxns', 'lb', and 'ub'.
%     scaleFactor (double): Non-negative factor to scale bounds by (default: 1).
%     rxnList (char or cell array of char): Reaction ID(s) to scale (default: all reactions).
%
% Returns:
%     modelOut (struct): Model with updated lb and ub fields for the selected reactions.

if nargin < 2 || isempty(scaleFactor)
    scaleFactor = 1;
end

if nargin < 3
    rxnList = {};
end

toyCheckModelFields(model, {'rxns', 'lb', 'ub'});

if scaleFactor < 0
    error('toyScaleBounds:negativeScaleFactor', ...
        'The scale factor must be non-negative.');
end

if isempty(rxnList)
    rxnBool = true(numel(model.rxns), 1);
else
    if ischar(rxnList)
        rxnList = {rxnList};
    end
    rxnBool = ismember(model.rxns, rxnList);
end

modelOut = model;
modelOut.lb(rxnBool) = scaleFactor * model.lb(rxnBool);
modelOut.ub(rxnBool) = scaleFactor * model.ub(rxnBool);

end


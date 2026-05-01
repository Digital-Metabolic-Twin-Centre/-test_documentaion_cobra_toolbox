function modelOut = toyScaleBounds(model, scaleFactor, rxnList)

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


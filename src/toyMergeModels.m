function mergedModel = toyMergeModels(modelA, modelB, mergedID)
% Merges two metabolic model structures into a single combined model with a unified metabolite set and concatenated reactions.
%
% Args:
%     modelA (struct): First metabolic model with fields S, rxns, mets, lb, ub, c.
%     modelB (struct): Second metabolic model with fields S, rxns, mets, lb, ub, c.
%     mergedID (char, optional): Identifier for the merged model (default: 'mergedToyModel').
%
% Returns:
%     mergedModel (struct): Combined model with merged mets, concatenated rxns/S/lb/ub/c, and id.

if nargin < 3 || isempty(mergedID)
    mergedID = 'mergedToyModel';
end

toyCheckModelFields(modelA, {'S', 'rxns', 'mets', 'lb', 'ub', 'c'});
toyCheckModelFields(modelB, {'S', 'rxns', 'mets', 'lb', 'ub', 'c'});

[mergedMets, ~] = union(modelA.mets, modelB.mets, 'stable');
[~, metIndexA] = ismember(modelA.mets, mergedMets);
[~, metIndexB] = ismember(modelB.mets, mergedMets);
mergedS = sparse(numel(mergedMets), numel(modelA.rxns) + numel(modelB.rxns));
mergedS(metIndexA, 1:numel(modelA.rxns)) = modelA.S;
mergedS(metIndexB, numel(modelA.rxns) + (1:numel(modelB.rxns))) = modelB.S;

mergedModel = struct();
mergedModel.id = mergedID;
mergedModel.mets = mergedMets(:);
mergedModel.rxns = [modelA.rxns(:); modelB.rxns(:)];
mergedModel.S = mergedS;
mergedModel.lb = [modelA.lb(:); modelB.lb(:)];
mergedModel.ub = [modelA.ub(:); modelB.ub(:)];
mergedModel.c = [modelA.c(:); modelB.c(:)];

end

function model = toyBuildModel(modelID)
% Builds a small toy metabolic model struct for autodoc fixture testing.
%
% Args:
%     modelID (char, optional): Identifier assigned to the model. Defaults to 'toyCobraModel' if omitted or empty.
%
% Returns:
%     model (struct): Toy model containing metabolites, reactions, stoichiometric matrix (S), bounds (lb/ub), objective (c), and gene rules.

if nargin < 1 || isempty(modelID)
    modelID = 'toyCobraModel';
end

model = struct();
model.id = modelID;
model.description = 'Small model used for autodoc fixture testing';
model.mets = {'glc[e]'; 'glc[c]'; 'pyr[c]'; 'lac[c]'; 'lac[e]'};
model.metNames = {'glucose external'; 'glucose cytosol'; ...
    'pyruvate cytosol'; 'lactate cytosol'; 'lactate external'};
model.rxns = {'EX_glc'; 'GLCtex'; 'GLYCOLYSIS'; 'LDH'; 'EX_lac'};
model.rxnNames = {'glucose exchange'; 'glucose transport'; ...
    'toy glycolysis'; 'lactate dehydrogenase'; 'lactate exchange'};
model.S = sparse([ ...
    -1, -1,  0,  0,  0; ...
     0,  1, -1,  0,  0; ...
     0,  0,  2, -1,  0; ...
     0,  0,  0,  1, -1; ...
     0,  0,  0,  0,  1]);
model.lb = [-10; 0; 0; -1000; 0];
model.ub = [0; 1000; 1000; 1000; 1000];
model.c = [0; 0; 1; 0; 0];
model.genes = {'toyGene1'; 'toyGene2'};
model.rules = {''; ''; 'x(1)'; 'x(2)'; ''};
model.grRules = {''; ''; 'toyGene1'; 'toyGene2'; ''};
model.b = zeros(numel(model.mets), 1);
model.csense = repmat('E', numel(model.mets), 1);

end


function normalizedRules = toyNormalizeGeneRules(grRules)
% Normalizes gene-reaction rule strings by trimming whitespace, collapsing repeated spaces, standardizing 'and'/'or' operator spacing, and converting to lowercase.
%
% Args:
%     grRules (char|cell): Single gene rule string or cell array of gene rule strings.
%
% Returns:
%     normalizedRules (cell): Cell array of normalized, lowercase gene rule strings.

if ischar(grRules)
    grRules = {grRules};
end

normalizedRules = cell(size(grRules));

for i = 1:numel(grRules)
    rule = strtrim(grRules{i});
    rule = regexprep(rule, '\s+', ' ');
    rule = regexprep(rule, '\s+and\s+', ' and ', 'ignorecase');
    rule = regexprep(rule, '\s+or\s+', ' or ', 'ignorecase');
    normalizedRules{i} = lower(rule);
end

end


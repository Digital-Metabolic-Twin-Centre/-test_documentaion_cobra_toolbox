function normalizedRules = toyNormalizeGeneRules(grRules)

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


function [exchangeRxnBool, exchangeRxns] = toyFindExchangeRxns(model)
% Identifies exchange reactions in a metabolic model based on stoichiometry or naming convention.
%
% Args:
%     model (struct): Metabolic model containing fields 'S' (stoichiometric matrix) and 'rxns' (reaction IDs cell array).
%
% Returns:
%     exchangeRxnBool (logical array): Boolean vector flagging exchange reactions.
%     exchangeRxns (cell array): Identifiers of the exchange reactions.

toyCheckModelFields(model, {'S', 'rxns'});

nRxns = numel(model.rxns);
exchangeRxnBool = false(nRxns, 1);

for i = 1:nRxns
    exchangeRxnBool(i) = nnz(model.S(:, i)) == 1 || startsWith(model.rxns{i}, 'EX_');
end

exchangeRxns = model.rxns(exchangeRxnBool);

end


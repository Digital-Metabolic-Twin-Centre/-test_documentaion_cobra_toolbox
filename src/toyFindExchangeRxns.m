function [exchangeRxnBool, exchangeRxns] = toyFindExchangeRxns(model)

toyCheckModelFields(model, {'S', 'rxns'});

nRxns = numel(model.rxns);
exchangeRxnBool = false(nRxns, 1);

for i = 1:nRxns
    exchangeRxnBool(i) = nnz(model.S(:, i)) == 1 || startsWith(model.rxns{i}, 'EX_');
end

exchangeRxns = model.rxns(exchangeRxnBool);

end


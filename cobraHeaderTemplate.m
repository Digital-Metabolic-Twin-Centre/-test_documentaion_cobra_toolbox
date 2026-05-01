function [output1, output2] = cobraHeaderTemplate(model, requiredArg, optionalArg)
% Briefly describe what the function does in one or two lines.
%
% USAGE:
%
%    [output1, output2] = cobraHeaderTemplate(model, requiredArg, optionalArg)
%
% INPUTS:
%    model:          COBRA model structure with fields relevant to this function
%    requiredArg:    required input argument
%
% OPTIONAL INPUTS:
%    optionalArg:    optional input argument (default: describe default value)
%
% OUTPUTS:
%    output1:        first output returned by the function
%    output2:        second output returned by the function
%
% EXAMPLE:
%
%    [output1, output2] = cobraHeaderTemplate(model, requiredArg);
%
% NOTE:
%
%    Add any important assumptions, solver requirements, or edge cases here.
%
% .. Author: - Your Name, Month Year

if nargin < 3
    optionalArg = [];
end

output1 = model;
output2 = {requiredArg, optionalArg};

end


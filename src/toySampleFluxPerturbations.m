function fluxSamples = toySampleFluxPerturbations(fluxVector, nSamples, noiseScale, randomSeed)
% Generates perturbed flux samples by adding Gaussian noise to a base flux vector.
%
% Args:
%     fluxVector (double vector): Base flux values to perturb.
%     nSamples (positive integer, optional): Number of samples to generate (default: 10).
%     noiseScale (double, optional): Standard deviation scale of the Gaussian noise (default: 0.01).
%     randomSeed (numeric, optional): Seed for the random number generator, for reproducibility.
%
% Returns:
%     fluxSamples (double matrix): Matrix of size numel(fluxVector) x nSamples containing perturbed flux samples.

if nargin < 2 || isempty(nSamples)
    nSamples = 10;
end

if nargin < 3 || isempty(noiseScale)
    noiseScale = 0.01;
end

if nargin >= 4 && ~isempty(randomSeed)
    rng(randomSeed);
end

if nSamples < 1 || floor(nSamples) ~= nSamples
    error('toySampleFluxPerturbations:invalidSampleCount', ...
        'The number of samples must be a positive integer.');
end

noise = noiseScale * randn(numel(fluxVector), nSamples);
fluxSamples = repmat(fluxVector(:), 1, nSamples) + noise;

end


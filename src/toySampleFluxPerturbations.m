function fluxSamples = toySampleFluxPerturbations(fluxVector, nSamples, noiseScale, randomSeed)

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


function [f, amplitude, df, peakHz, peakAmplitude] = computeSpectrum(x, fs)

validateattributes(x,{'numeric'},{'real','vector','nonempty','finite'});
validateattributes(fs,{'numeric'},{'real','finite','scalar','positive'});

x = double(x(:));
N = numel(x);
assert(N>=2);
df = fs/N;
f = (0:floor(N/2))' * df;
X = fft(x);
amplitude = abs(X(1:numel(f)))/N;

last = numel(f);
if mod(N,2)==0
    last = last - 1;
end
amplitude(2:last) = 2*amplitude(2:last);

peakHz = NaN;
peakAmplitude =  NaN;

if any(x ~= x(1))
    [peakAmplitude index] = max(amplitude(2:end));
    peakHz = f(index+1);
end


end


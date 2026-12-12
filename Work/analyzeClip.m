function [t,clip,f,a,df,peakHz,peakAmplitude] = analyzeClip(data,fs,ch,t0,t1)
assert(isscalar(ch) && ch>=1 && ch==fix(ch) && ch <= size(data,2), 'Invalid channel');
assert(t0 >= 0, 'Start time must be at least 0 seconds.');
assert(t1 > t0, 'End time must be greater than start time.');
durationSeconds = size(data,1)/fs;
assert(durationSeconds >= t1, 'End time exceeds the recording duration of %g seconds.', durationSeconds);

t = (0:size(data,1)-1)'/fs;
selected = t >= t0 & t < t1;
clip = data(selected,ch);
assert(numel(clip) >= 2, 'Select a longer interval containing at least two samples.');
t = t(selected);
[f,a,df,peakHz,peakAmplitude] = computeSpectrum(clip,fs);
end


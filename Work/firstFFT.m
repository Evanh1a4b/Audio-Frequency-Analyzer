%% 1. Make ten measurements. Read the table in the Command Window.
fs = 10;                 % measurements per second
toneHz = 7;              % change only this to 3 for the second run
N = 10;                  % number of measurements
t = (0:N-1)/fs;          % times: 0, 0.1, ..., 0.9 seconds
x = sin(2*pi*toneHz*t);  % measured height at each time
disp(table(t(:), x(:), 'VariableNames', {'Time_s','Sample'}));

%% 2. Look at the same data in two ways. Read the figure from top to bottom.
X = fft(x);
binSpacingHz = fs/N;
binHz = (0:N-1)*binSpacingHz;
twoSidedMagnitude = abs(X)/N;

figure;
subplot(2,1,1);
stem(t,x,'filled');
xlabel('Time (s)'); ylabel('Sample value');
title(sprintf('%g Hz input sampled %g times per second',toneHz,fs));

subplot(2,1,2);
stem(binHz,twoSidedMagnitude,'filled');
xlabel('Frequency (Hz), unshifted FFT'); ylabel('Two-sided magnitude');
title('Two peaks from one real sine wave');
xticks(binHz); grid on;

%% 3. Report the strongest positive frequency. Read the printed result.
% Index 1 is DC (0 Hz). For this ten-sample example, search indices 2 to 6.
searchIndices = 2:(floor(N/2)+1);
[~,positionInSearch] = max(twoSidedMagnitude(searchIndices));
peakIndex = searchIndices(positionInSearch);
fprintf('Strongest one-sided peak: %g Hz (MATLAB index %d)\n', ...
    binHz(peakIndex),peakIndex);


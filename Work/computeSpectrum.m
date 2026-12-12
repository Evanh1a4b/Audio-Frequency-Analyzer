function [f, amplitude, df, peakHz, peakAmplitude] = computeSpectrum(x, fs)
% Stage 2: turn one channel of samples into a one-sided spectrum.
% x contains the samples. fs is the sample rate in samples per second.

% HOW TO USE THIS FILE
% Set the MATLAB Current Folder to Work. Write code at each TODO, then save.
% Type the example commands in the Command Window, without the leading %.
% Request only the outputs you have implemented so far.

% STEP 1 (complete). Your frequency labels, in Hz.

N = numel(x);
df = fs/N;
f = (0:floor(N/2))' * df;

% STEP 2. Make a small test signal in the Command Window.
%   fs = 16;
%   t = (0:7)'/fs;
%   x = 0.5*sin(2*pi*4*t);
%   f = computeSpectrum(x,fs)
% Expect five rows: 0, 2, 4, 6, 8 Hz. The tone should appear in row 3.
% Inspect abs(fft(x))/numel(x) in the Command Window. Two entries have
% height 0.25: one belongs to +4 Hz, the other to -4 Hz.

% STEP 3. Give each frequency label its one-sided amplitude.
% TODO: Arrange the input samples as a column. Compute the FFT magnitudes,
% divide by N, and keep the first numel(f) entries in amplitude.
% Save. In the Command Window run:
%   [f,amplitude] = computeSpectrum(x,fs); disp([f amplitude])
% Before doubling, the 4 Hz row should have height 0.25.
% TODO: Double the retained heights that have a distinct negative partner.
% For N = 8 the retained bins are   0   1   2   3   4
% and their multipliers are         1   2   2   2   1
% DC always stands alone. For even N, Nyquist also stands alone.
% For odd N, the last retained bin has a partner and needs doubling.
% Save and repeat the same command. Expect 4 Hz beside 0.5.

% STEP 4. Report the strongest frequency above DC.
% TODO: Find the largest amplitude starting at row 2. Store its height in
% peakAmplitude. Convert its position in that shorter search back to a row
% of f, then use that row to obtain peakHz.
% In the example, position 2 in the search is row 3 in f, which is 4 Hz.
% Save and check:
%   [~,~,df,p,h] = computeSpectrum(x,fs); disp([df p h])
% Expected: 2, 4, 0.5 (spacing, strongest frequency, peak amplitude).

% STEP 5. Handle silence and constant signals.
% TODO: Adapt the peak search above so a constant input returns NaN for
% both peak outputs. Keep the DC amplitude visible in the spectrum.
%   [~,a,~,p,h] = computeSpectrum(0.25*ones(8,1),16); disp([a(1) p h])
% Expected: 0.25, NaN, NaN. Repeat with zeros(8,1): expect 0, NaN, NaN.

% STEP 6. Check the completed function in the Command Window.
% Odd length: the last bin should recover the full amplitude.
%   xOdd = 0.5*sin(2*pi*400*(0:8)/900);
%   [f,a,~,p,h] = computeSpectrum(xOdd,900); disp([p h])
% Expected: 400 Hz and 0.5. Both f and a should be columns.
% Even length: Nyquist must keep its original height.
%   [~,~,~,p,h] = computeSpectrum(0.5*(-1).^(0:7),8000); disp([p h])
% Expected: 4000 Hz and 0.5.
% Project milestone:
%   fs = 8000; t = (0:fs-1)'/fs;
%   [f,a,df,p,h] = computeSpectrum(0.5*sin(2*pi*440*t),fs);
%   disp([df p h]); stem(f,a,'.'); xlim([435 445])
% Expected: 1 Hz spacing, a peak at 440 Hz, and amplitude 0.5.

end

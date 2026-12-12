%% Stage 5 | Why can one steady tone produce several visible FFT bins?
% Use Work as your Current Folder. You need your Stage 2 computeSpectrum.
% Write your own experiment below each TODO; keep the cases comparable.
% Use generated samples so each trial has a known input frequency.

%% 1. Predict the result before plotting
% Hold the sampling rate at 8000 samples/s and the sine amplitude at 0.5.
% Trial   Tone (Hz)   Duration (s)   Samples   Bin spacing (Hz)
%   A       440            1          8000             1
%   B       440.5          1          8000             1
%   C       440.5          2         16000             0.5
% TODO: For each trial divide tone frequency by bin spacing. Which ratios
% are integers? Predict which plots will concentrate the tone in one bin.

%% 2. Generate and measure the three independent trials
% TODO: For each row above, calculate the sample count from duration and fs.
% Build the times starting at zero and ending one sample before duration.
% Generate one sine (same amplitude each time). Call computeSpectrum.
% Record trial name, sample count, returned spacing, peak Hz and peak height.
% Check the counts before plotting. Trial C needs twice as many actual
% samples as B; recording longer is the change being tested.

%% 3. Make a figure that lets you compare the trials fairly
% TODO: Use one panel per trial. Use stem so individual bins are visible.
% Use the returned frequency axis for each trial. Label Hz and peak amplitude.
% For all three panels show 435 to 446 Hz and heights from 0 to 0.55.
% Title each panel with the input frequency and duration. Save the figure.
% A: look for 440 Hz at 0.5. B: inspect the 440 and 441 Hz bins and their
% neighbors; the largest height is below 0.5. C: expect 440.5 Hz at 0.5.
% Tiny rounding residuals in A and C are normal.

%% 4. Explain what changed
% TODO: Write two sentences in comments beneath this section.
% A versus B: what changed while duration and bin spacing stayed fixed?
% B versus C: why can the same tone land on a bin in the longer recording?
% Checkpoint: point to the middle panel and explain why multiple visible bins
% can come from one input tone. Keep the figure for your final demonstration.

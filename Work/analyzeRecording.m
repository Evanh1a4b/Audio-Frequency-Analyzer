%% Stage 4 | Which tone is present in one channel during one interval?
% Start after verifySpectrum passes. Use Work as your MATLAB Current Folder.
% Write the script one section at a time. Begin with one measurement.
% Your final result will be four observations from the same stereo WAV.

%% 1. Load the recording and inspect its shape
% TODO: Build the path from Work to ../Resources/flightPractice.wav.
% Read the file with audioread; keep both the sample matrix and sampling rate.
% Check in the Command Window: size(y) and fs, if you named them y and fs.
% Expected: 16000 rows, 2 columns, 8000 samples/s. Duration: 2 seconds.
% Each row is a time instant. Each column is a channel.

%% 2. Select channel 1 from 0 seconds up to 1 second
% TODO: Make a column of timestamps from the zero-based sample numbers.
% Choose rows with time >= start AND time < end. Select just one channel.
% For [0,1) you want MATLAB rows 1 through 8000 of column 1.
% For [1,2) you want rows 8001 through 16000. No row belongs to both.
% Before computing the FFT, check that your first clip is 8000 by 1.
% Its first timestamp is 0 and its last timestamp is 7999/8000 seconds.

%% 3. Analyze and plot the first clip
% TODO: Pass the selected samples and the file's fs to computeSpectrum.
% Plot the waveform against its selected timestamps. On another set of axes,
% plot the returned amplitudes against their frequency labels. Label the units.
% Print the channel, interval, sample count, bin spacing, peak Hz and height.
% Expected: 8000 samples, 1 Hz spacing, strongest peak 440 Hz near 0.5.
% A smaller peak at 880 Hz is a second tone. Allow 1e-4 for WAV amplitudes.

%% 4. Change one selection at a time
% TODO: Record four rows: channel | start | end | count | peak Hz | height.
% Try channel 1 first and second seconds, then channel 2 over both intervals.
% Checks: ch1 -> 440 then 880 Hz; ch2 -> 660 Hz then no nonzero peak.
% Inspect the last waveform and its DC bin. Why is the readout missing?
% Display a no-peak message when peakHz is NaN.

%% 5. Prepare the selection code for App Designer
% Once the script works, create analyzeClip.m in Work as your own function.
% Inputs in order: recording matrix, fs, channel number, start time, end time.
% Outputs: selected times, clip, frequency axis, amplitudes, bin spacing,
% strongest frequency, peak amplitude. Keep file loading and plotting here.
% TODO: Move the reusable selection and measurement steps into that function.
% Reject a missing channel, reversed/out-of-range times, or under two samples.
% Call the helper from this script and repeat the four checks from section 4.
% Done when both versions give the same measurements and a bad interval
% produces an understandable error.

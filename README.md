# MATLAB Audio Frequency Analyzer

Open a WAV file, select a channel and time interval, and measure the strongest nonzero frequency. The app displays the full waveform, selection boundaries, and a one-sided amplitude spectrum.

## Run the App Designer version

Use MATLAB Desktop (tested in R2026b). Set Current Folder to [Work](Work), then enter `AudioFrequencyAnalyzer` in the Command Window. Keep the app, computeSpectrum.m and analyzeClip.m together. The [Resources](Resources) folder contains three WAV files for testing the analyzer.

1. Click **Load WAV** and select [stereo-channel-test.wav](Resources/stereo-channel-test.wav).
2. Select channel 1, enter 0 and 1 seconds, and click **Analyze**. Look for 440 Hz at amplitude 0.5, 8,000 samples and 1 Hz bin spacing.
3. Change the interval to 1–2 seconds and click **Analyze** again. The peak moves to 880 Hz at 0.35. Channel 2 gives 660 Hz at 0.4 in the first second and a constant 0.25 in the second.

The start time is included and the end is excluded. A constant has only a DC component. The peak search skips DC and reports no nonzero peak for constant signals. Amplitudes use the sample scale. A strong harmonic can be the largest peak even when the perceived pitch is lower.

## Custom FFT experiment

[efft.m](Work/efft.m) computes the forward transform and [iefft.m](Work/iefft.m) reconstructs the samples. Both use recursive splitting for even lengths and direct transforms for odd lengths. The analyzer uses MATLAB’s built-in FFT.

Both functions passed 24 MATLAB cases covering real and complex row and column vectors of lengths 1, 8, 9, 10, 64 and 125. The maximum absolute error across forward, inverse and round-trip comparisons was 1.29 × 10⁻¹¹.

## Reproduce the measurements

Run these scripts from Work. Each uses base MATLAB.

- `verifySpectrum` checks generated tones, odd and even sample counts, silence and DC.
- `analyzeRecording` checks all four channel and interval combinations and plots their spectra.
- `leakageExperiment` regenerates the comparison below. To repeat in the app, load [spectral-leakage-440.5Hz.wav](Resources/spectral-leakage-440.5Hz.wav) and analyze 0–1 and 0–2 seconds. Zoom to 435–446 Hz.

![Measured FFT peaks for three tone and duration combinations](Work/leakage-comparison.png)

At one second the bins are 1 Hz apart. The 440.5 Hz tone falls halfway between two bins and the largest measured amplitude is about 0.3185. Over two seconds the bins are 0.5 Hz apart and the recording contains 881 complete cycles. The peak then lands at 440.5 Hz with amplitude 0.5.

## Test results

The App Designer callbacks passed the four stereo cases, the 0.25 s and 0.5 s intervals, and the two-second selection (880 Hz at 0.275). Switching to [mono-400Hz.wav](Resources/mono-400Hz.wav) produced 400 Hz at 0.5 with 4 Hz spacing. Five invalid selections triggered errors. Cancelling preserved the readout. The automated run simulated file selection and captured alert messages.

[Project plan](MATLAB%20Audio%20Frequency%20Analyzer%20Project%20Plan.docx)

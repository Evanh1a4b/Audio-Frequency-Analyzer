# MATLAB Audio Frequency Analyzer

A MATLAB learning project for measuring which frequencies are present in a WAV recording. The App Designer interface lets you choose a channel and time interval, see the selected waveform, and measure its strongest frequency using a one-sided FFT amplitude spectrum.

Open MATLAB in the Work folder and run AudioFrequencyAnalyzer. Choose Load WAV to select a recording, then click Analyze. The [Word project plan](MATLAB%20Audio%20Frequency%20Analyzer%20Project%20Plan.docx) includes the implementation milestones, test signals, and reading guide.

## From samples to a spectrum

This project builds on the Sampling / Aliasing Visualizer. The visualizer starts with a known frequency and generates samples. The analyzer starts with samples and their sampling rate and estimates the frequencies they contain.

The first milestone is a known-answer test. A one-second, 440 Hz sine wave sampled at 8,000 samples per second with amplitude 0.5 should produce a peak at 440 Hz with amplitude 0.5. A second experiment changes the tone to 440.5 Hz to explore how interval length affects the measured spectrum.

## Features

- Load a WAV file and display its sampling rate, duration, and channel count.
- Select a channel and highlight the analysis interval on the waveform.
- Plot the one-sided amplitude spectrum in hertz and report the strongest nonzero-frequency peak, its amplitude, and the FFT bin spacing.
- Verify the calculation with known tones, silence, stereo channels, and signals at the Nyquist frequency.

## Custom FFT experiment

[Work/efft.m](Work/efft.m) explores how to compute the discrete Fourier transform. For even lengths it splits the samples into two interleaved sequences, transforms each recursively, and combines the results with complex phase factors. For odd lengths greater than one it evaluates the DFT directly.

**Status — in progress.** The current declaration `function efft()` omits the input and output used by the body. The intended interface is `function X = efft(x)`. The app uses MATLAB’s built-in `fft` in [computeSpectrum.m](Work/computeSpectrum.m).

After correcting the declaration, compare the complex outputs of `efft(x)` and `fft(x)` for lengths 1, 8, 9 and 10. Test row and column vectors and check that the output shape matches the input. Comparing complex values catches phase errors that magnitude plots can hide.

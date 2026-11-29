# MATLAB Audio Frequency Analyzer

A MATLAB learning project for measuring which frequencies are present in a WAV recording. The planned App Designer interface will let you choose a channel and time interval, see the selected waveform, and measure its strongest frequency using a one-sided FFT amplitude spectrum.

**Project status:** Planning. The [Word project plan](MATLAB%20Audio%20Frequency%20Analyzer%20Project%20Plan.docx) includes the implementation milestones, test signals, and reading guide.

## From samples to a spectrum

This project builds on the Sampling / Aliasing Visualizer. The visualizer starts with a known frequency and generates samples. The analyzer starts with samples and their sampling rate and estimates the frequencies they contain.

The first milestone is a known-answer test. A one-second, 440 Hz sine wave sampled at 8,000 samples per second with amplitude 0.5 should produce a peak at 440 Hz with amplitude 0.5. A second experiment changes the tone to 440.5 Hz to explore how interval length affects the measured spectrum.

## Planned features

- Load a WAV file and display its sampling rate, duration, and channel count.
- Select a channel and highlight the analysis interval on the waveform.
- Plot the one-sided amplitude spectrum in hertz and report the strongest nonzero-frequency peak, its amplitude, and the FFT bin spacing.
- Verify the calculation with known tones, silence, stereo channels, and signals at the Nyquist frequency.

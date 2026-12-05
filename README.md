# Biosignal Labs

Two lab projects from the course **Medical Measurement Lab** (Labor Medizinische Messtechnik), Hochschule Trier, summer semester 2025. Both were done in a team of two; the analysis was done in MATLAB.

| Project | Signals | Key results |
|---|---|---|
| [EEG analysis](eeg/) | EEG (raw, delta, theta, alpha, beta) | Alpha power −80 % when opening the eyes (Berger effect); alpha amplitude −29 % during difficult mental arithmetic |
| [EMG analysis](emg/) | EMG biceps and triceps, grip force | Mean triceps amplitude rose from 0.18 to 0.42 mV (×2.3) as force increased from 43 to 84 N; co-activation of the biceps |

## Methods

- Recording with ADInstruments LabChart and surface electrodes
- Band-pass filtering into frequency bands
- Power spectral density and amplitude spectrum
- Band power by numerical integration
- Segmentation by measurement condition and descriptive statistics (mean, standard deviation, variance)

## Note

The raw measurement data is not included. The scripts are excerpts of the analysis code from the lab reports.

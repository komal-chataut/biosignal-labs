# EEG analysis: artefacts, Berger effect and mental activity

Medical Measurement Lab, Hochschule Trier, summer semester 2025 (team of two).

## Setup

- EEG recorded with LabChart and adhesive surface electrodes
- Raw signal filtered into the delta (0.5–3.5 Hz), theta (4–7 Hz), alpha (8–13 Hz) and beta (13–30 Hz) bands
- Four experiments: artefacts (blinking, eye and head movement), eyes open vs. closed, mental arithmetic, acoustic stimulation with music

## Analysis (MATLAB)

- Power spectral density and amplitude spectrum per condition
- Band power by numerical integration (trapz) over the alpha and beta bands
- Peak frequency, peak amplitude and mean amplitude per band
- Results exported automatically to a table for the report

## Results

| Experiment | Result |
|---|---|
| Eyes closed vs. open | Alpha power 25.8 µV² vs. 5.64 µV², a drop of about 80 % when opening the eyes (Berger effect). Alpha peak at about 10 Hz |
| Mental arithmetic | Mean alpha amplitude −5 % (easy task) and −29 % (difficult task) compared with rest (alpha blocking) |
| Artefacts | Blinking caused the largest, short amplitude peaks; head movement caused smaller but longer, broadband disturbances |
| Music | Alpha power 10–26 % above rest under all music conditions; beta power highest with loud classical music (about +20 %) |

## Files

- [eeg_band_analysis.m](eeg_band_analysis.m): band power, peaks and export per condition

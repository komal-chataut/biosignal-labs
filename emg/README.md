# EMG analysis: muscle activity, force and co-activation

Medical Measurement Lab, Hochschule Trier, summer semester 2025 (team of two).

## Setup

- Surface EMG on biceps and triceps, grip force transducer for force measurement
- Part 1: four loads (0.5 kg, 1 kg, 2 kg, 5 kg), biceps and triceps tensed alternately
- Part 2: isometric triceps contraction at four force levels (about 43, 51, 67 and 84 N)

## Analysis (MATLAB)

- Segmentation of the recording by force level
- Per segment and channel: mean absolute amplitude, standard deviation and variance (in mV)
- Mean, standard deviation and variance of the grip force (in N)

## Results

| Force [N] | Biceps mean [mV] | Triceps mean [mV] |
|---|---|---|
| 43.3 | 0.017 | 0.180 |
| 51.5 | 0.036 | 0.242 |
| 67.4 | 0.032 | 0.365 |
| 83.5 | 0.041 | 0.421 |

- The mean triceps amplitude rose from 0.18 to 0.42 mV (×2.3) as the force increased.
- The biceps stayed active at a much lower level: co-activation of the antagonist, which stabilises the elbow joint.
- With higher loads, the EMG became both larger and denser (more motor units recruited).

## Nerve conduction velocity

Our own measurement of the median nerve did not give a reliable muscle response. The velocity was therefore calculated from reference data provided in the lab (latencies 9 ms and 6 ms, distance assumed as 25 cm). The result of about 83 m/s is above literature values of over 49–55 m/s, mainly because of the assumed distance and reading errors in the latencies.

## Files

- [emg_statistics.m](emg_statistics.m): segmentation and statistics per force level

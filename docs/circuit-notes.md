# The Steward: design notes

All DSP is in `Source/dsp/LevelRider.h` (no JUCE dependency, tested by `tests/DspTest.cpp`).

## Meter
Average-rectified input drives a 2nd-order low-pass (zeta 0.8, omega0 13.1 rad/s): 99% at 300 ms,
about 1.5% overshoot. Scale factor 2*sqrt(2)/pi makes a sine at the reference RMS read 0 VU.
The needle deflection is 10^((VU-3)/20), so full scale is +3 VU, like the classic scale.

## Loudness
K-weighting per BS.1770 (high shelf + 38 Hz high-pass), mean-square integrated over 0.4 s (momentary)
and 3 s (short-term), with a warm start so the first seconds are not biased.

## Gate
A fast 50 ms measurement closes the gate when the level is below the Gate setting, or more than 12 dB
below the recent short-term average (a pause). While closed the gain is held and the short-term estimate
is frozen. If the signal stays quieter for more than 1.5 s it is treated as a new scene and the estimate
restarts from the current level.

## Gain rider
Goal = reference + target. Wanted gain = goal - estimate, limited to +/- Range. Deadband 0.25 dB.
Rate = 12^speed dB/s up, twice that down, scaled up to 4x when far from target.

## Limiter
Lookahead 1.5 ms, minimum-window plus boxcar smoothing, 80 ms release. Reported to the host as latency.

## Assumptions
Reference levels and ballistics follow common practice; this is not a certified meter. Check
broadcast compliance with a dedicated loudness meter.

## Tests
VU rise (-41.9 dB at 10 ms, -0.1 dB at 300 ms), K-weighting response, limiter ceiling, quiet/hot
input leveling within 1 dB, gate hold in silence, scene-change re-leveling.

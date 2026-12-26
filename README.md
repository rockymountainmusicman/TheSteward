# The Steward

A VU meter with built-in intelligent gain staging. Put it last in the signal chain: it measures the
program level, rides the gain to hold a target VU level, and catches stray peaks with a lookahead
limiter. Mono and stereo VST3 (mono in -> stereo out also works).

This is an independent design and is not affiliated with or endorsed by any hardware or software maker.

## Controls

| Control | What it does |
|---|---|
| On | Off = unity gain, no limiting (meters keep running) |
| Auto Level | On = the rider holds the target level. Off = fixed Manual gain |
| Limiter | Lookahead peak limiter at the Ceiling (1.5 ms lookahead) |
| 0 VU = | The dBFS RMS level that reads 0 VU (default -18 dBFS) |
| Target | Level to hold, -12 to +6 VU (default 0) |
| Speed | How fast the gain moves (about 1 to 12 dB/s; cuts are twice as fast as boosts) |
| Range | Maximum boost or cut, 3 to 24 dB |
| Manual | Fixed gain used when Auto Level is off |
| Ceiling | Limiter ceiling, -6 to 0 dBFS |
| Gate | Below this loudness the rider holds its gain, so silence and pauses are not boosted |

HOLD lights when the gate is holding the gain. LIMIT lights when the limiter is reducing gain.
The bar shows the gain being applied. The readout shows short-term loudness in LUFS.

## How it works

* VU meters use a 300 ms second-order ballistic (about 1.5% overshoot) on the averaged rectified signal,
  calibrated so a sine at the reference level reads 0 VU.
* The rider measures K-weighted loudness (ITU-R BS.1770 filters) over 3 s, with a 0.4 s momentary
  reading used to react to scene changes. Gain moves slowly with a small deadband so it does not pump.
* The plugin reports the limiter latency (about 1.5 ms) to the host.

See `docs/circuit-notes.md` for the design details.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / The Steward` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the The Steward built into The Workshop.

## Build

Push to GitHub. The Actions workflow builds Windows, macOS and Linux VST3s with JUCE 8 and runs the
DSP tests. The Windows run also produces `TheSteward-installer` (unsigned; SmartScreen will warn).

Local build:

    cmake -B build -DCMAKE_BUILD_TYPE=Release
    cmake --build build --config Release
    ctest --test-dir build -C Release

Copy the `.vst3` from `build/TheSteward_artefacts/Release/VST3` to `C:\Program Files\Common Files\VST3\Umberfield Audio`.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TheSteward-Windows** (from *Build*): run `TheSteward-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TheSteward-Mac** (from *Build Mac*): open `TheSteward-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TheSteward-Linux** (from *Build*): unpack `TheSteward-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.

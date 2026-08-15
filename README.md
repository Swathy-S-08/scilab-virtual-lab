# Scilab Virtual Lab (SVL)

## Problem Statement
Many students don't have consistent access to physics, electronics, or
signal-processing lab equipment — due to cost, safety concerns, or simply
not having the hardware. Scilab Virtual Lab (SVL) addresses this by letting
students run interactive, parameter-driven experiments across Physics,
Mathematics, Electronics, and Signal Processing entirely in software, with
real formulas, live plots, and built-in theory explanations — no physical
equipment required.

*(See `Problem_Statement.pdf` in this submission for the full problem statement, objective, and intended users/use case.)*

## Overview
SVL is a desktop application built entirely with Scilab's native
`uicontrol`/`figure` GUI components (no GUI Builder). Every experiment
follows the same learning pattern: set parameters (with units and valid
ranges shown) → click Run → see a live plot and formula-based result →
optionally open "Theory" for a short explanation of the concept.

![Home page](source_code/screenshots/Home-page.png)

## Software Requirements
- Scilab (developed and tested on Scilab 2026.1.0; should work on any
  recent Scilab 6.x/2024+ release with the standard `gui` module enabled)
- No additional toolboxes, ATOMS modules, or external installations required
- Windows, macOS, or Linux — anywhere Scilab itself runs

## Toolboxes Used
None. SVL is built entirely with Scilab's built-in `gui` module —
`uicontrol`, `figure`, `newaxes`, and related core functions — with no
external toolboxes, ATOMS packages, or third-party dependencies.

## Features
- **4 labs, 14 experiments** — Physics, Mathematics, Electronics, Signal Processing
- **3 utilities** — Unit Converter, Scientific Calculator, CSV Viewer
- **Theory popups** on every experiment explaining the concept and formula
- **Color-coded labs** for quick visual navigation from Home
- **Breadcrumb navigation** on every page
- **Input validation** — invalid numeric input is flagged (highlighted) instead of failing silently
- **Reset to Defaults** on every experiment
- **Dropdowns** for categorical choices (wave type, filter type, unit category) instead of numeric codes

![Physics Lab menu](source_code/screenshots/Lab-menu-page.png)

## Labs & Experiments

### Physics Lab
| Experiment | What it demonstrates |
|---|---|
| Projectile Motion | Trajectory under gravity; x = u cos(θ)t, y = h + u sin(θ)t − 0.5gt² |
| Pendulum | Small-angle oscillation; T = 2π√(L/g) |
| Simple Harmonic Motion | Displacement, velocity, acceleration; x = A cos(ωt+φ) |
| Circular Motion | Centripetal acceleration and force; a_c = v²/r |

![Projectile Motion](source_code/screenshots/Physics-experiment.png)

### Mathematics Lab
| Experiment | What it demonstrates |
|---|---|
| Fourier Series | Square wave approximation via odd harmonics |
| Matrix Transformations | Rotation, scale, and shear applied to a shape |
| Numerical Methods | Newton's method root-finding on x³ − x − 2 = 0 |
| Function Explorer | Quadratic function, vertex, and discriminant |

![Fourier Series](source_code/screenshots/Mathematics-experiment.png)

### Electronics Lab
| Experiment | What it demonstrates |
|---|---|
| RC Circuit | Capacitor charging; Vc(t) = Vs(1 − e^(−t/RC)) |
| RLC Circuit | Damped oscillation in a series RLC circuit |
| Filter Response | Low-pass vs. high-pass frequency response |

![RC Circuit](source_code/screenshots/Electronics-experiment.png)

### Signal Processing Lab
| Experiment | What it demonstrates |
|---|---|
| Signal Generator | Sine, square, and triangle waveform generation |
| FFT | Time-domain signal converted to frequency spectrum |
| Noise Removal | Moving-average smoothing of a noisy signal |

![Signal Generator with dropdown](source_code/screenshots/DSP-experiment.png)

### Utilities
| Tool | What it does |
|---|---|
| Unit Converter | Length, mass, and temperature conversion |
| Scientific Calculator | Evaluates any Scilab math expression |
| CSV Viewer | Loads a CSV file, previews rows, plots a column, shows stats (mean/std/min/max) |

![Utilities menu](source_code/screenshots/12_utilities.png)
![CSV Viewer with data loaded](source_code/screenshots/CSV-viewer.png)

## Notable GUI Features
Two features worth highlighting for GUI/interactivity evaluation:

**Theory popups** — every experiment has a "Theory ?" button opening a short
explanation of the concept and formula, so the tool teaches rather than
just computes.

![Theory popup](source_code/screenshots/Theory.png)

**Input validation** — typing an invalid value into a parameter box
highlights it in pink and falls back to the last valid value, instead of
crashing or failing silently.

![Invalid input flagged](source_code/screenshots/Wrong-input.png)

**Dropdowns** — categorical choices (filter type, wave type, unit category)
use `popupmenu` dropdowns instead of numeric codes, for both usability and
GUI component variety.

![Dropdown in use](source_code/screenshots/Drop-down.png)

## Sample Output (Correctness Verification)

**Projectile Motion** — u=30 m/s, θ=45°, h=0 m, g=9.81 m/s²
→ Time of flight: 4.33 s, Max height: 22.94 m, Range: 91.86 m
(matches the closed-form kinematic solution computed by hand)

![Projectile Motion result](source_code/screenshots/Physics-experiment.png)

**Pendulum** — L=1 m, θ₀=15°, g=9.81 m/s²
→ Period T = 2.01 s
(T = 2π√(L/g) = 2π√(1/9.81) ≈ 2.006 s — matches within rounding)

![Pendulum result](source_code/screenshots/Pendulum-result.png)

**RLC Circuit** — Vs=5V, R=20Ω, L=100mH, C=100µF
→ ω₀ ≈ 316.23 rad/s, α ≈ 100, ωd ≈ 301.15 rad/s
(ω₀ = 1/√(LC), α = R/(2L), ωd = √(ω₀² − α²) — all consistent with the plotted damped oscillation)

![RLC Circuit result](source_code/screenshots/RLC-result.png)

## Project Structure
```
VirtualLab/
├── main.sce                    ← run this to launch
├── config.sci                   ← theme/layout constants
├── utils.sci                     ← shared GUI helper functions
└── pages/
    ├── home.sci
    ├── physics_lab.sci             physics_experiments.sci
    ├── math_lab.sci                  math_experiments.sci
    ├── electronics_lab.sci            electronics_experiments.sci
    ├── dsp_lab.sci                      dsp_experiments.sci
    ├── utilities_lab.sci                 utilities_experiments.sci
    └── about.sci
```

## How to Run
1. Open Scilab.
2. Set the current directory to the `VirtualLab` folder.
3. Run `main.sce` (F5 in SciNotes, or `exec('main.sce')` in the console).
4. The Home window opens with navigation to every lab.

## Built With
Scilab's native GUI toolkit — `uicontrol`, `figure`, `newaxes` — written
directly by hand (no GUI Builder), for full control over layout,
consistency, and code readability.

## Team
- **Name:** Swathy S
- **Made for:** Scilab GUIVerse Hackathon

## References
No external code was copied or reused. Scilab's official Spoken Tutorial
series (introductory lectures covering Scilab GUI Builder) was watched as
background learning material before development began. The GUI in this
project, however, was written entirely by hand using `uicontrol`/`figure`
rather than GUI Builder, for greater control over layout, consistency, and
code structure across 14+ experiment pages (see "Built With" below).

All formulas implemented (projectile motion, pendulum period, RC/RLC
circuit response, Fourier series, FFT, etc.) are standard, well-known
results from introductory physics, circuit theory, and signal processing.

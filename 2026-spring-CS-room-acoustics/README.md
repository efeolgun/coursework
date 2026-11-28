# Measuring the acoustics of a reverberant room

Audio Signal Processing, Spring 2026, CentraleSupélec.

A team of three (Harshit, Efe, Nevanth) measured room impulse responses in a corridor and a staircase. The excitation was white noise, and the response was estimated by cross-correlation. RT60 and EDT come from Schroeder integration, and C50, C80 and the direct-to-reverberant ratio (DRR) are energy ratios.

My part was the synthetic check (`sim.py`): for a synthetic response with a known RT60 of 0.80 s, the estimator returns RT60 0.80 s and EDT 0.80 s.

Limitation: the recordings were dominated by background noise (correlation 0.028 and 0.006, about 6 dB of decay), so the measured RT60 and EDT do not describe the rooms. `exp_diagnostic.png` shows this.

| File | What it is |
|---|---|
| [`exp_diagnostic.png`](exp_diagnostic.png) | Result figure |
| [`exp_fig.py`](exp_fig.py) | Python source |
| [`requirements.txt`](requirements.txt) | Python packages |
| [`sim.py`](sim.py) | Python source |
| [`sim_validation.png`](sim_validation.png) | Result figure |

## Run

Install the Python packages with `pip install -r requirements.txt`. `python sim.py` validates the estimator on a synthetic impulse response. `exp_fig.py` needs the recorded WAV files of the experiment, which are not included.

Part of the portfolio at <https://efeolgun.github.io/>.

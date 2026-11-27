# Measuring the acoustics of a reverberant room

Audio Signal Processing, Spring 2026, CentraleSupélec.

Room impulse responses measured with a loudspeaker and a microphone in a corridor and a staircase, estimated by frequency-domain deconvolution. RT60, EDT, C50, C80 and the direct-to-reverberant ratio come from Schroeder integration. A synthetic impulse response with a known RT60 validates the estimator.

Team of three.

| File | What it is |
|---|---|
| [`__pycache__/`](__pycache__) |  |
| [`exp_diagnostic.png`](exp_diagnostic.png) | Result figure |
| [`exp_fig.py`](exp_fig.py) | Python source |
| [`requirements.txt`](requirements.txt) | Python packages |
| [`sim.py`](sim.py) | Python source |
| [`sim_validation.png`](sim_validation.png) | Result figure |
| [`slides.pdf`](slides.pdf) | Presentation slides |

## Run

Install the Python packages with `pip install -r requirements.txt`. `python sim.py` validates the estimator on a synthetic impulse response. `exp_fig.py` needs the recorded WAV files of the experiment, which are not included.

Part of the portfolio at <https://efeolgun.github.io/>.

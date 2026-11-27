# Music pitch detection and auto-tuning

EE 473 Introduction to Digital Signal Processing, Fall 2025, Boğaziçi University.

A closed-loop auto-tuner for monophonic vocals. It detects the fundamental frequency frame by frame with autocorrelation and with the cepstrum, maps it to the nearest note, and shifts the pitch with a phase vocoder. Autocorrelation with center clipping gave the most stable results on amateur recordings.

With Mert Karahan. My part: autocorrelation with center clipping, and the user interface..

| File | What it is |
|---|---|
| [`app.py`](app.py) | Python source |
| [`autotuner.py`](autotuner.py) | Python source |
| [`dsp_algorithms.py`](dsp_algorithms.py) | Python source |
| [`report.pdf`](report.pdf) | Final report |
| [`slides.pdf`](slides.pdf) | Presentation slides |

Part of the portfolio at <https://efeolgun.github.io/>.

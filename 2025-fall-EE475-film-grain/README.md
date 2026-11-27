# Film grain across eras: spectral analysis and restoration

EE 475 Introduction to Image Processing, Fall 2025, Boğaziçi University.

Noise in a 1925 silent film, a 1963 film and a 1984 VHS-era film has different physics: impulse dirt and flicker, Gaussian grain, and tape hiss with chroma noise. The project measures the power spectral density of each and builds era-specific restoration pipelines with temporal filtering and color-space decomposition, because textbook spatial filters failed on real footage.

Individual.

| File | What it is |
|---|---|
| [`__pycache__/`](__pycache__) |  |
| [`extract_frames.sh`](extract_frames.sh) | Extracts frames from the source films with ffmpeg |
| [`figures/`](figures) | Figures |
| [`filtering_experiments.py`](filtering_experiments.py) | Python source |
| [`main.py`](main.py) | Python source |
| [`noise_characterization.py`](noise_characterization.py) | Python source |
| [`report.pdf`](report.pdf) | Final report |
| [`requirements.txt`](requirements.txt) | Python packages |
| [`slides.pdf`](slides.pdf) | Presentation slides |

## Run

Install the Python packages with `pip install -r requirements.txt`. You also need ffmpeg. `python main.py` downloads the film clips and runs the analysis. The other two scripts take an image and an output folder, for example `python noise_characterization.py frame.png out/`.

Part of the portfolio at <https://efeolgun.github.io/>.

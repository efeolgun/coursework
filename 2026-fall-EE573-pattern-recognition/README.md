# Pattern recognition: PCA, Fisher discriminant, Gaussian mixtures and Parzen windows

EE 573 Pattern Recognition (graduate course), Fall 2026, Boğaziçi University.

Project 1: PCA approximation error and the Fisher linear discriminant on 50 classes of descriptors. Project 2: Gaussian and Gaussian-mixture classifiers trained with EM on five Washington RGB-D object classes, with k-means initialization that reached a higher likelihood than random starts in every class. Project 3: Parzen window and k-nearest-neighbor classifiers on the same data, with a test that shows the estimates do not converge when the window shrinks as h1/sqrt(n) in 74 dimensions.

Individual.

| File | What it is |
|---|---|
| [`project1/`](project1) | Project 1: PCA approximation error and Fisher linear discriminant (report and MATLAB code) |
| [`project2/`](project2) | Project 2: Gaussian mixture classifiers trained with EM (report and MATLAB code) |
| [`project3/`](project3) | Project 3: Parzen windows and k-nearest neighbors (report and MATLAB code) |

## Run

Each `projectN/ProjN.m` is a MATLAB script. It reads the course dataset from a `data` folder next to it. The dataset is course material and is not included.

Part of the portfolio at <https://efeolgun.github.io/>.

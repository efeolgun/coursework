# Micro-expression analysis for deepfake detection

ArVis Technology, AI R&D internship, July to August 2024 (Istanbul).

## Context

The internship team of five built a multimodal deepfake detector. Each member
worked on one signal: lip reading, liveness detection, eye and iris tracking,
speech-to-emotion, and micro-expressions. The idea is that a face-swap video
often shows emotions that do not agree with each other across these signals.
The team presented the work at the ArVis DeepTech/AI 2024 Demo Day on
29 August 2024 and placed 3rd of 19 projects.

My part was the micro-expression module. A micro-expression is an involuntary
facial movement that lasts less than about a third of a second.

## What this code does

1. It reads frames from a webcam or a video file.
2. It finds the face (OpenCV Haar cascade) and crops it.
3. It computes dense optical flow (Farneback) between consecutive face crops
   and codes the flow as a color image: hue is direction, brightness is speed.
4. A ResNet-18 classifier scores each flow image for five classes:
   Other, Anger, Contempt, Happiness, Surprise.
5. A desktop window (PyQt5) shows the video and a live bar chart of the
   scores, averaged over the last five flow frames.

## Credit and license

The classifier `model_2_60acc.pt` and the preprocessing come from the
Hugging Face Space
[Brightttttt/Micro_expression](https://huggingface.co/spaces/Brightttttt/Micro_expression),
which is licensed under AGPL-3.0. That Space is a Gradio demo on still images.
My work is the live desktop application around the model: camera and video
input, the optical-flow stream, the face crop, and the live chart. Because the
code is derived from an AGPL-3.0 project, this folder is also under AGPL-3.0
(<https://www.gnu.org/licenses/agpl-3.0.html>).

The model file is not in this repository. Download `model_2_60acc.pt` from the
Space above and put it next to `app.py`.

## Run

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python app.py
```

## Files

| File | What it is |
|---|---|
| `microexpression.py` | Face crop, optical flow, model input and prediction. No GUI code. |
| `app.py` | The desktop application. |
| `original_2024/app.py` | The application as I wrote it during the internship. |
| `original_2024/upstream_gradio_app.py` | The Gradio demo from the Hugging Face Space, for comparison. |

## Review in November 2026

I reviewed the 2024 code and fixed these problems in the current version:

- Color channels: for uploaded videos the flow image was built in BGR order,
  for the camera in RGB order. The model saw swapped red and blue channels on
  uploaded videos.
- No face crop: the model was trained on cropped faces, but the 2024 app gave
  it the full frame, so background motion counted as facial motion.
- Noise: between two still frames the flow is almost zero. Min-max
  normalization then turned camera noise into a full-contrast image. Frames
  with a mean motion below 0.05 pixels are now skipped.
- Double work on uploads: the app first processed the whole video in one
  blocking call (the window froze), then processed it again live and replaced
  the first result. Now there is one live pass and a summary at the end.
- Setup: `requirements.txt` listed only PyTorch, and the model path worked only
  when you started the app from its own folder.

Limits that remain: the model reports about 60% accuracy (it is in the file
name). It compares consecutive frames, while micro-expression datasets usually
compare the onset frame with the peak frame. Treat the scores as a demo signal,
not as a detector.

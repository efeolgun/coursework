"""Micro-expression recognition from optical flow (no GUI code here).

The classifier is the ResNet-18 TorchScript model `model_2_60acc.pt` from the
Hugging Face Space "Brightttttt/Micro_expression" (AGPL-3.0). It takes one
optical-flow image (HSV-coded, RGB order, 224x224) and returns scores for five
classes. This module turns video frames into that input.

Changes from the 2024 version (see original_2024/app.py):
- Both the upload path and the camera path build the flow image in RGB order.
  The 2024 upload path built it in BGR order, so the red and blue channels
  were swapped for uploaded videos only.
- The face is cropped before the flow is computed. The model was trained on
  cropped faces, and the 2024 version used the full frame.
- Frames with almost no motion are skipped. Min-max normalization of a near
  zero flow field turns sensor noise into a full-contrast image.
- The model path is resolved next to this file, with a clear error message.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path

import cv2
import numpy as np
import torch
from PIL import Image
from torchvision import transforms as T

CLASSES = ["Other", "Anger", "Contempt", "Happiness", "Surprise"]
MODEL_PATH = Path(__file__).resolve().parent / "model_2_60acc.pt"
IMG_SIZE = 224
MIN_MEAN_MAGNITUDE = 0.05  # pixels per frame; below this the flow is noise

_TRANSFORM = T.Compose([
    T.Resize((IMG_SIZE, IMG_SIZE)),
    T.ToTensor(),
    T.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225]),
])

_FACE_CASCADE = cv2.CascadeClassifier(
    cv2.data.haarcascades + "haarcascade_frontalface_default.xml"
)


def load_model(path: Path = MODEL_PATH) -> torch.jit.ScriptModule:
    if not path.exists():
        raise FileNotFoundError(
            f"Model file not found: {path}\n"
            "Download model_2_60acc.pt (see README.md) and put it next to this file."
        )
    model = torch.jit.load(str(path), map_location="cpu").eval()
    for p in model.parameters():
        p.requires_grad = False
    return model


def crop_face(frame_rgb: np.ndarray, last_box: tuple | None = None):
    """Return (square face crop, box). Falls back to the last box, then the full frame."""
    gray = cv2.cvtColor(frame_rgb, cv2.COLOR_RGB2GRAY)
    faces = _FACE_CASCADE.detectMultiScale(gray, scaleFactor=1.1, minNeighbors=5, minSize=(60, 60))
    if len(faces):
        x, y, w, h = max(faces, key=lambda f: f[2] * f[3])  # largest face
        box = (int(x), int(y), int(w), int(h))
    elif last_box is not None:
        box = last_box
    else:
        return cv2.resize(frame_rgb, (IMG_SIZE, IMG_SIZE)), None
    x, y, w, h = box
    crop = frame_rgb[y:y + h, x:x + w]
    return cv2.resize(crop, (IMG_SIZE, IMG_SIZE)), box


def flow_image(prev_gray: np.ndarray, curr_gray: np.ndarray) -> np.ndarray | None:
    """Farneback flow between two face crops, coded as an RGB image.

    Returns None when the mean motion is below MIN_MEAN_MAGNITUDE.
    """
    flow = cv2.calcOpticalFlowFarneback(prev_gray, curr_gray, None, 0.5, 3, 15, 3, 5, 1.2, 0)
    mag, ang = cv2.cartToPolar(flow[..., 0], flow[..., 1])
    if float(mag.mean()) < MIN_MEAN_MAGNITUDE:
        return None
    hsv = np.zeros((*prev_gray.shape, 3), dtype=np.uint8)
    hsv[..., 0] = (ang * 180 / np.pi / 2).astype(np.uint8)
    hsv[..., 1] = 255
    hsv[..., 2] = cv2.normalize(mag, None, 0, 255, cv2.NORM_MINMAX).astype(np.uint8)
    return cv2.cvtColor(hsv, cv2.COLOR_HSV2RGB)


def predict(model, flow_images: list[np.ndarray]) -> dict[str, float]:
    """Average softmax scores over a list of RGB flow images."""
    if not flow_images:
        return {c: 0.0 for c in CLASSES}
    batch = torch.stack([_TRANSFORM(Image.fromarray(f)) for f in flow_images])
    with torch.no_grad():
        probs = torch.softmax(model(batch), dim=1).mean(dim=0)
    return {c: float(p) for c, p in zip(CLASSES, probs)}


@dataclass
class StreamState:
    """Keeps the state between frames for live prediction."""
    window: int = 5
    prev_gray: np.ndarray | None = None
    box: tuple | None = None
    buffer: list = field(default_factory=list)
    history: list = field(default_factory=list)  # every prediction, for a summary

    def reset(self) -> None:
        self.prev_gray, self.box = None, None
        self.buffer.clear()
        self.history.clear()

    def push(self, model, frame_rgb: np.ndarray) -> dict[str, float] | None:
        """Add one frame. Returns new scores when the window is full, else None."""
        face, self.box = crop_face(frame_rgb, self.box)
        gray = cv2.cvtColor(face, cv2.COLOR_RGB2GRAY)
        result = None
        if self.prev_gray is not None:
            img = flow_image(self.prev_gray, gray)
            if img is not None:
                self.buffer.append(img)
                if len(self.buffer) >= self.window:
                    result = predict(model, self.buffer[-self.window:])
                    self.history.append(result)
                    self.buffer.pop(0)
        self.prev_gray = gray
        return result

    def summary(self) -> dict[str, float] | None:
        if not self.history:
            return None
        return {c: float(np.mean([h[c] for h in self.history])) for c in CLASSES}

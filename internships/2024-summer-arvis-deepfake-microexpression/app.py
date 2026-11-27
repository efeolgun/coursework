"""Desktop app: live micro-expression scores from a webcam or a video file.

Run:  python app.py
The model file must be next to this file (see README.md).

Changes from the 2024 version (original_2024/app.py):
- Uploaded videos are no longer processed twice. The 2024 version first ran a
  blocking pass over the whole file (the window froze), then the live timer
  overwrote that result frame by frame. Now one live pass runs, and the chart
  shows the average over the whole video when the video ends.
- The detected face is drawn on the video, so you can see what the model reads.
"""

import sys

import cv2
import matplotlib
matplotlib.use("QtAgg")
import matplotlib.pyplot as plt
from matplotlib.backends.backend_qtagg import FigureCanvasQTAgg as FigureCanvas
from PyQt5.QtCore import QSize, Qt, QTimer
from PyQt5.QtGui import QImage, QPixmap
from PyQt5.QtWidgets import (QApplication, QFileDialog, QHBoxLayout, QLabel,
                             QMainWindow, QMessageBox, QPushButton, QVBoxLayout,
                             QWidget)

from microexpression import CLASSES, StreamState, load_model


class CameraApp(QMainWindow):
    def __init__(self, model):
        super().__init__()
        self.model = model
        self.setWindowTitle("Micro-expression Recognition")
        self.setMinimumSize(QSize(800, 600))
        self.resize(1000, 900)

        buttons = QHBoxLayout()
        for text, slot in [("Upload Video", self.upload_video), ("Open Camera", self.open_camera),
                           ("Stop", self.stop_video), ("Restart Video", self.restart_video)]:
            b = QPushButton(text, self)
            b.clicked.connect(slot)
            buttons.addWidget(b)
        buttons.setAlignment(Qt.AlignCenter)

        self.video_label = QLabel(self)
        self.video_label.setAlignment(Qt.AlignCenter)
        self.video_label.setFixedHeight(500)
        self.status = QLabel("", self)
        self.status.setAlignment(Qt.AlignCenter)

        self.figure = plt.figure(facecolor="#f0f0f0")
        self.canvas = FigureCanvas(self.figure)
        self.canvas.setFixedHeight(300)

        layout = QVBoxLayout()
        layout.addLayout(buttons)
        layout.addWidget(self.video_label)
        layout.addWidget(self.status)
        layout.addWidget(self.canvas)
        container = QWidget()
        container.setLayout(layout)
        self.setCentralWidget(container)

        self.timer = QTimer()
        self.timer.timeout.connect(self.update_frame)
        self.cap = None
        self.is_camera = False
        self.state = StreamState()

    # --- sources -------------------------------------------------------------
    def open_camera(self):
        self.stop_video()
        self.cap = cv2.VideoCapture(0)
        if not self.cap.isOpened():
            QMessageBox.warning(self, "Camera", "Could not open the camera.")
            self.cap = None
            return
        self.is_camera = True
        self.timer.start(30)

    def upload_video(self):
        name, _ = QFileDialog.getOpenFileName(self, "Open Video File", "",
                                              "Video Files (*.avi *.mp4 *.mov *.mkv)")
        if not name:
            return
        self.stop_video()
        self.cap = cv2.VideoCapture(name)
        if not self.cap.isOpened():
            QMessageBox.warning(self, "Video", f"Could not open {name}.")
            self.cap = None
            return
        self.is_camera = False
        self.timer.start(30)

    def restart_video(self):
        if self.cap is not None and not self.is_camera:
            self.cap.set(cv2.CAP_PROP_POS_FRAMES, 0)
            self.state.reset()
            self.timer.start(30)

    def stop_video(self):
        self.timer.stop()
        if self.cap is not None:
            self.cap.release()
            self.cap = None
        self.video_label.clear()
        self.state.reset()

    # --- main loop -----------------------------------------------------------
    def update_frame(self):
        if self.cap is None:
            return
        ok, frame = self.cap.read()
        if not ok or frame is None:
            self.timer.stop()
            summary = self.state.summary()
            if summary is not None:
                self.plot(summary, "Average over the whole video")
            self.status.setText("End of video.")
            return
        if self.is_camera:
            frame = cv2.flip(frame, 1)
        frame = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)

        scores = self.state.push(self.model, frame)
        if scores is not None:
            self.plot(scores, "Micro-expression predictions (last 5 flow frames)")
        self.status.setText("Face found" if self.state.box else "No face found: using the full frame")

        shown = frame.copy()
        if self.state.box:
            x, y, w, h = self.state.box
            cv2.rectangle(shown, (x, y), (x + w, y + h), (0, 200, 0), 2)
        h, w, c = shown.shape
        img = QImage(shown.data, w, h, c * w, QImage.Format_RGB888)
        self.video_label.setPixmap(QPixmap.fromImage(img).scaled(self.video_label.size(), Qt.KeepAspectRatio))

    def plot(self, scores, title):
        self.figure.clear()
        ax = self.figure.add_subplot(111)
        bars = ax.bar(CLASSES, [scores[c] for c in CLASSES], color="#3b6e8f")
        for bar in bars:
            ax.text(bar.get_x() + bar.get_width() / 2, bar.get_height() + 0.01,
                    f"{bar.get_height():.2f}", ha="center", va="bottom", fontsize=10)
        ax.set_ylim(0, 1)
        ax.set_title(title, fontsize=13)
        ax.set_ylabel("Probability")
        ax.grid(True, axis="y", linestyle="--", alpha=0.5)
        self.figure.tight_layout()
        self.canvas.draw()

    def closeEvent(self, event):
        self.stop_video()
        event.accept()


if __name__ == "__main__":
    app = QApplication(sys.argv)
    try:
        model = load_model()
    except FileNotFoundError as e:
        QMessageBox.critical(None, "Model missing", str(e))
        sys.exit(1)
    window = CameraApp(model)
    window.show()
    sys.exit(app.exec_())

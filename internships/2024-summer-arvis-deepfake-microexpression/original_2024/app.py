import sys
import torch
import cv2
import numpy as np
from PIL import Image
from torchvision import transforms as T
from PyQt5.QtWidgets import QApplication, QMainWindow, QPushButton, QLabel, QVBoxLayout, QHBoxLayout, QWidget, QFileDialog
from PyQt5.QtCore import Qt, QTimer, QSize
from PyQt5.QtGui import QImage, QPixmap, QFont
import matplotlib.pyplot as plt
from matplotlib.backends.backend_qt5agg import FigureCanvasQTAgg as FigureCanvas

# Define emotion classes
classes = ["Other", "Anger", "Contempt", "Happiness", "Surprise"]

# Load the model
def load_model():
    model = torch.jit.load('model_2_60acc.pt', map_location=torch.device('cpu')).eval()
    for param in model.parameters():
        param.requires_grad = False
    return model

model = load_model()

# Preprocess data
optical_flow_t = T.Compose([
    T.Resize((224, 224)),
    T.ToTensor(),
    T.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225]),
])

# Video Frame Extraction and Optical Flow Calculation
def extract_optical_flow(video_path, img_size):
    cap = cv2.VideoCapture(video_path)
    ret, prev_frame = cap.read()
    if not ret:
        return [], []
    prev_frame_gray = cv2.cvtColor(prev_frame, cv2.COLOR_BGR2GRAY)
    original_frames = [cv2.resize(prev_frame, (img_size, img_size))]
    flow_frames = []

    while cap.isOpened():
        ret, frame = cap.read()
        if not ret:
            break
        curr_frame_gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        flow = cv2.calcOpticalFlowFarneback(prev_frame_gray, curr_frame_gray, None, 0.5, 3, 15, 3, 5, 1.2, 0)
        prev_frame_gray = curr_frame_gray

        hsv = np.zeros_like(frame)
        hsv[..., 1] = 255
        mag, ang = cv2.cartToPolar(flow[..., 0], flow[..., 1])
        hsv[..., 0] = ang * 180 / np.pi / 2
        hsv[..., 2] = cv2.normalize(mag, None, 0, 255, cv2.NORM_MINMAX)
        flow_rgb = cv2.cvtColor(hsv, cv2.COLOR_HSV2BGR)
        flow_rgb_resized = cv2.resize(flow_rgb, (img_size, img_size))
        flow_frames.append(flow_rgb_resized)
        original_frames.append(cv2.resize(frame, (img_size, img_size)))

    cap.release()
    return original_frames, flow_frames

# Combine Predictions
def combine_predictions(predictions):
    avg_probs = {cls: 0 for cls in classes}
    for preds in predictions:
        for cls, prob in preds.items():
            avg_probs[cls] += prob
    for cls in avg_probs:
        avg_probs[cls] /= len(predictions)
    return avg_probs

# Real-time Prediction Function
def predict_micro_expression_realtime(flow_frames):
    predictions = []
    for flow_frame in flow_frames:
        processed_img = optical_flow_t(Image.fromarray(flow_frame))
        tb = torch.unsqueeze(processed_img, dim=0)

        with torch.no_grad():
            output = model(tb.to(torch.device('cpu')))  # Use CPU instead of MPS
            probs = torch.nn.functional.softmax(output[0], dim=0)
        top5_prob, top5_idx = torch.topk(probs, 5)
        preds = {classes[idx]: prob.item() for idx, prob in zip(top5_idx, top5_prob)}
        predictions.append(preds)

    combined_preds = combine_predictions(predictions)
    return combined_preds

# Batch Prediction for Uploaded Videos
def predict_micro_expression(video_file):
    _, flow_frames = extract_optical_flow(video_file, 224)
    if not flow_frames:
        return {"Error": "Could not process video."}
    return predict_micro_expression_realtime(flow_frames)

# PyQt5 GUI Integration with Chart
class CameraApp(QMainWindow):
    def __init__(self):
        super().__init__()

        self.setWindowTitle("Micro-expression Recognition")
        self.setMinimumSize(QSize(800, 600))  # Set minimum size for smaller screens
        self.resize(1000, 900)  # Set initial size to fit a larger monitor

        # Buttons
        self.open_camera_button = QPushButton("Open Camera", self)
        self.open_camera_button.clicked.connect(self.open_camera)
        self.upload_video_button = QPushButton("Upload Video", self)
        self.upload_video_button.clicked.connect(self.upload_video)
        self.stop_video_button = QPushButton("Stop Video", self)
        self.stop_video_button.clicked.connect(self.stop_video)
        self.restart_video_button = QPushButton("Restart Video", self)
        self.restart_video_button.clicked.connect(self.restart_video)

        # Video display label
        self.video_label = QLabel(self)
        self.video_label.setAlignment(Qt.AlignCenter)
        self.video_label.setFixedHeight(500)  # Adjust height to make the video larger

        # Matplotlib Figure for Plotting
        self.figure = plt.figure(facecolor='#f0f0f0')
        self.canvas = FigureCanvas(self.figure)
        self.canvas.setFixedHeight(300)  # Adjust height to balance with video

        # Layouts
        button_layout = QHBoxLayout()
        button_layout.addWidget(self.upload_video_button)
        button_layout.addWidget(self.open_camera_button)
        button_layout.addWidget(self.stop_video_button)
        button_layout.addWidget(self.restart_video_button)
        button_layout.setAlignment(Qt.AlignCenter)

        main_layout = QVBoxLayout()
        main_layout.addLayout(button_layout)
        main_layout.addWidget(self.video_label)
        main_layout.addWidget(self.canvas)

        container = QWidget()
        container.setLayout(main_layout)
        self.setCentralWidget(container)

        # Timer for updating frames
        self.timer = QTimer()
        self.timer.timeout.connect(self.update_frame)

        # Video capture variables
        self.cap = None
        self.is_camera = False
        self.prev_frame_gray = None
        self.frame_buffer = []
        self.last_predictions = None  # Store the last predictions

    def open_camera(self):
        self.stop_video()
        self.cap = cv2.VideoCapture(0)
        if not self.cap.isOpened():
            print("Failed to open camera.")
            return
        self.is_camera = True
        self.timer.start(30)

    def upload_video(self):
        options = QFileDialog.Options()
        file_name, _ = QFileDialog.getOpenFileName(self, "Open Video File", "", "Video Files (*.avi *.mp4 *.mov *.mkv)", options=options)
        if file_name:
            self.stop_video()
            self.cap = cv2.VideoCapture(file_name)
            if not self.cap.isOpened():
                print(f"Failed to open video file: {file_name}")
                return

            self.is_camera = False
            self.timer.start(30)

            predictions = predict_micro_expression(file_name)
            self.last_predictions = predictions  # Store predictions
            self.plot_predictions(predictions)

    def update_frame(self):
        if self.cap is None:
            return

        ret, frame = self.cap.read()
        if ret and frame is not None:
            if self.is_camera:
                # Flip the frame to correct the mirroring effect for the camera feed
                frame = cv2.flip(frame, 1)

            # Convert BGR to RGB (to fix inverted colors)
            frame = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)

            # Convert frame to grayscale
            frame_gray = cv2.cvtColor(frame, cv2.COLOR_RGB2GRAY)

            # Calculate optical flow if there is a previous frame
            if self.prev_frame_gray is not None:
                flow = cv2.calcOpticalFlowFarneback(self.prev_frame_gray, frame_gray, None, 0.5, 3, 15, 3, 5, 1.2, 0)

                hsv = np.zeros_like(frame)
                hsv[..., 1] = 255
                mag, ang = cv2.cartToPolar(flow[..., 0], flow[..., 1])
                hsv[..., 0] = ang * 180 / np.pi / 2
                hsv[..., 2] = cv2.normalize(mag, None, 0, 255, cv2.NORM_MINMAX)
                flow_rgb = cv2.cvtColor(hsv, cv2.COLOR_HSV2RGB)

                # Accumulate frame in buffer for averaging
                self.frame_buffer.append(flow_rgb)
                if len(self.frame_buffer) >= 5:
                    predictions = predict_micro_expression_realtime(self.frame_buffer[-5:])
                    self.last_predictions = predictions  # Store predictions
                    self.plot_predictions(predictions)
                    self.frame_buffer.pop(0)

            # Update the previous frame
            self.prev_frame_gray = frame_gray

            # Show the frame
            height, width, channel = frame.shape
            step = channel * width
            q_img = QImage(frame.data, width, height, step, QImage.Format_RGB888)
            scaled_q_img = q_img.scaled(self.video_label.size(), Qt.KeepAspectRatio)
            self.video_label.setPixmap(QPixmap.fromImage(scaled_q_img))
        else:
            self.timer.stop()

    def stop_video(self):
        self.timer.stop()
        if self.cap is not None:
            self.cap.release()
            self.cap = None
        self.video_label.clear()
        self.prev_frame_gray = None
        self.frame_buffer.clear()

    def restart_video(self):
        if not self.is_camera and self.cap is not None:
            self.cap.set(cv2.CAP_PROP_POS_FRAMES, 0)
            self.timer.start(30)

    def plot_predictions(self, predictions):
        self.figure.clear()
        ax = self.figure.add_subplot(111)

        # Bar chart with a modern color palette
        colors = plt.cm.viridis(np.linspace(0.2, 0.8, len(predictions)))
        bars = ax.bar(predictions.keys(), predictions.values(), color=colors)

        # Add grid lines
        ax.grid(True, linestyle='--', alpha=0.6)

        # Add labels on the bars
        for bar in bars:
            yval = bar.get_height()
            ax.text(bar.get_x() + bar.get_width()/2, yval + 0.01, f'{yval:.2f}', ha='center', va='bottom', fontsize=10)

        # Set chart parameters
        ax.set_ylim([0, 1])
        ax.set_title('Micro-expression Predictions', fontsize=14, pad=20)
        ax.set_ylabel('Probability', fontsize=12)
        ax.set_xlabel('Emotion', fontsize=12)

        ax.tick_params(axis='x', labelsize=10)
        ax.tick_params(axis='y', labelsize=10)

        # Adjust layout to prevent overlap
        self.figure.tight_layout(pad=2.0)

        self.canvas.draw()

    def closeEvent(self, event):
        self.stop_video()
        event.accept()

if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = CameraApp()
    window.show()
    sys.exit(app.exec_())
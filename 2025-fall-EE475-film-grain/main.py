import os
import subprocess
import cv2
import numpy as np
import matplotlib.pyplot as plt
import yt_dlp
from skimage.restoration import denoise_wavelet
from collections import deque

# ==========================================
# 1. CONFIGURATION
# ==========================================
OUTPUT_DIR = "project_final_submission_v4"
if not os.path.exists(OUTPUT_DIR):
    os.makedirs(OUTPUT_DIR)

CLIPS = {
    "1925_Phantom": {
        "url": "https://archive.org/details/ThePhantomoftheOpera", 
        "start": "00:42:42", "duration": "8",
        "era_label": "1920s Deflicker+Temporal (Refined)"
    },
    "1963_Charade": {
        "url": "https://archive.org/details/Charade19631280x696",
        "start": "00:36:50", "duration": "8",
        "era_label": "1960s Wavelet-Structure (Locked)"
    },
    "1984_Threads": {
        "url": "https://archive.org/details/threads_202007",
        "start": "00:55:15", "duration": "8",
        "era_label": "1980s LAB-Soft (Refined)"
    }
}

# ==========================================
# 2. UTILITY FUNCTIONS
# ==========================================

def compute_psd(image):
    if len(image.shape) == 3:
        image = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    f = np.fft.fft2(image)
    fshift = np.fft.fftshift(f)
    magnitude_spectrum = 20 * np.log(np.abs(fshift) + 1e-6)
    return magnitude_spectrum

def save_comparison_plot(original, restored, era_name, filename):
    psd_orig = compute_psd(original)
    psd_rest = compute_psd(restored)
    
    fig, axs = plt.subplots(2, 2, figsize=(12, 10))
    
    axs[0, 0].imshow(cv2.cvtColor(original, cv2.COLOR_BGR2RGB))
    axs[0, 0].set_title(f"Original Frame\n({era_name})")
    axs[0, 0].axis('off')

    axs[0, 1].imshow(cv2.cvtColor(restored, cv2.COLOR_BGR2RGB))
    axs[0, 1].set_title(f"Restored Frame\n({era_name})")
    axs[0, 1].axis('off')

    axs[1, 0].imshow(psd_orig, cmap='inferno')
    axs[1, 0].set_title("PSD Noise Fingerprint")
    axs[1, 0].axis('off')

    axs[1, 1].imshow(psd_rest, cmap='inferno')
    axs[1, 1].set_title("PSD Restored")
    axs[1, 1].axis('off')

    plt.tight_layout()
    plt.savefig(os.path.join(OUTPUT_DIR, filename), dpi=300)
    plt.close()

def smart_sharpen(image, amount=1.0):
    """
    Standard Unsharp Masking
    """
    gaussian = cv2.GaussianBlur(image, (0, 0), 2.0)
    sharpened = cv2.addWeighted(image, 1.0 + amount, gaussian, -amount, 0)
    return sharpened

# ==========================================
# 3. REFINED RESTORATION PIPELINES
# ==========================================

def deflicker_brightness(frame, brightness_history):
    """
    Stabilizes exposure flickering.
    """
    lab = cv2.cvtColor(frame, cv2.COLOR_BGR2LAB)
    l, a, b = cv2.split(lab)
    
    current_mean = np.mean(l)
    
    if len(brightness_history) > 0:
        target_mean = np.mean(brightness_history)
        if current_mean > 0:
            gain = target_mean / current_mean
            l = cv2.multiply(l, gain)
            l = np.clip(l, 0, 255).astype(np.uint8)
            
    brightness_history.append(current_mean)
    
    merged = cv2.merge([l, a, b])
    return cv2.cvtColor(merged, cv2.COLOR_LAB2BGR)

def pipeline_phantom_refined(frame_buffer, brightness_hist):
    """
    1920s REFINED:
    - Deflicker (Same as before)
    - Temporal Strength: Reduced from 4.0 -> 3.0 (More Detail)
    - Added: Gentle Sharpening (0.5) to pop texture
    """
    # Deflicker the new frame
    frame_buffer[-1] = deflicker_brightness(frame_buffer[-1], brightness_hist)
    
    # Temporal NLM
    mid_idx = 2
    denoised = cv2.fastNlMeansDenoisingColoredMulti(
        list(frame_buffer), mid_idx, 5, None, 
        3, 4, 7, 21  # h=3 (Luma), hColor=4.0
    )
    
    # Subtle detail recovery
    final = smart_sharpen(denoised, amount=0.5)
    return final

def pipeline_charade_locked(frame):
    """
    1960s LOCKED:
    - Wavelet (Soft)
    - Structure Sharpening
    """
    frame_float = frame.astype(np.float32) / 255.0
    denoised_float = denoise_wavelet(
        frame_float, channel_axis=-1, method='BayesShrink', 
        mode='soft', wavelet='db2', rescale_sigma=True 
    )
    denoised = (denoised_float * 255).astype(np.uint8)
    final = smart_sharpen(denoised, amount=1.2)
    return final

def pipeline_threads_natural(frame):
    """
    1980s NATURAL:
    - LAB Space
    - CLAHE: Reduced clipLimit 2.0 -> 1.1 (Less "HDR" look)
    - Chroma: Median -> Gaussian (Smoother, less plastic)
    - Luma Denoise: Reduced h=3 -> h=2 (More grain, less blur)
    """
    # 1. Convert to LAB
    lab = cv2.cvtColor(frame, cv2.COLOR_BGR2LAB)
    l, a, b = cv2.split(lab)
    
    # 2. Process Lightness (Natural Detail)
    # Very gentle CLAHE for slight haze removal
    clahe = cv2.createCLAHE(clipLimit=1.1, tileGridSize=(8,8))
    l_eq = clahe.apply(l)
    
    # Barely touching the luma noise to keep film texture
    l_clean = cv2.fastNlMeansDenoising(l_eq, None, h=2, templateWindowSize=7, searchWindowSize=21)
    
    # 3. Process Color (Soft Clean)
    # Gaussian Blur instead of Median makes color bleed natural, not blocky
    a_clean = cv2.GaussianBlur(a, (7, 7), 0)
    b_clean = cv2.GaussianBlur(b, (7, 7), 0)
    
    # 4. Merge
    merged = cv2.merge([l_clean, a_clean, b_clean])
    return cv2.cvtColor(merged, cv2.COLOR_LAB2BGR)

# ==========================================
# 4. MASTER LOOP
# ==========================================

def process_video_final(input_path, output_name, pipeline_type):
    if input_path is None: return

    cap = cv2.VideoCapture(input_path)
    width = int(cap.get(cv2.CAP_PROP_FRAME_WIDTH))
    height = int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT))
    fps = cap.get(cv2.CAP_PROP_FPS)
    total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    
    out_path = os.path.join(OUTPUT_DIR, f"{output_name}_restored.mp4")
    out = cv2.VideoWriter(out_path, cv2.VideoWriter_fourcc(*'mp4v'), fps, (width * 2, height))

    frame_buffer = deque(maxlen=5)      
    brightness_hist = deque(maxlen=10)
    
    print(f"[*] Processing {output_name} | Type: {pipeline_type}")

    frame_count = 0
    target_plot_frame = total_frames // 2 

    while True:
        ret, frame = cap.read()
        if not ret: break
        
        frame_buffer.append(frame)
        cleaned = frame.copy()

        # Apply Pipelines
        if pipeline_type == "phantom":
            if len(frame_buffer) < 5: 
                cleaned = deflicker_brightness(frame, brightness_hist)
            else:
                cleaned = pipeline_phantom_refined(frame_buffer, brightness_hist)
        
        elif pipeline_type == "charade":
            cleaned = pipeline_charade_locked(frame)
            
        elif pipeline_type == "threads":
            cleaned = pipeline_threads_natural(frame)

        # Write & Plot
        combined = np.hstack((frame, cleaned))
        out.write(combined)

        if frame_count == target_plot_frame:
            print("    -> Capturing Analysis Plot...")
            save_comparison_plot(frame, cleaned, output_name, f"analysis_{output_name}.png")

        frame_count += 1
        if frame_count % 30 == 0: print(f"    ...frame {frame_count}")

    cap.release()
    out.release()
    print(f"    -> Saved to {out_path}\n")

# ==========================================
# 5. EXECUTION
# ==========================================
def download_clip(url, start, dur, name):
    path = os.path.join(OUTPUT_DIR, f"{name}.mp4")
    if os.path.exists(path): return path
    print(f"[*] Downloading {name}...")
    ydl_opts = {'format': 'best', 'quiet': True}
    with yt_dlp.YoutubeDL(ydl_opts) as ydl:
        url = ydl.extract_info(url, download=False)['url']
    cmd = ["ffmpeg", "-y", "-ss", start, "-i", url, "-t", dur, "-c:v", "libx264", "-crf", "18", path]
    subprocess.run(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return path

if __name__ == "__main__":
    # 1. Phantom
    c = CLIPS["1925_Phantom"]
    p = download_clip(c['url'], c['start'], c['duration'], "phantom")
    process_video_final(p, "phantom", "phantom")

    # 2. Charade
    c = CLIPS["1963_Charade"]
    p = download_clip(c['url'], c['start'], c['duration'], "charade")
    process_video_final(p, "charade", "charade")

    # 3. Threads
    c = CLIPS["1984_Threads"]
    p = download_clip(c['url'], c['start'], c['duration'], "threads")
    process_video_final(p, "threads", "threads")
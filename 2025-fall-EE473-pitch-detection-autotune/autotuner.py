import numpy as np
import librosa
from dsp_algorithms import (
    autocorrelation_pitch, 
    cepstrum_pitch, 
    get_nearest_note, 
    bandpass_filter, 
    smooth_pitch_contour
)

def autotune_audio(y, sr, method='autocorrelation', silence_thresh_db=-40):
    hop_length = 512
    frame_length = 2048
    
    # Bandpass Filter the entire signal
    y_filtered = bandpass_filter(y, sr)
    
    # dB threshold to linear amplitude
    amp_threshold = 10 ** (silence_thresh_db / 20)

    pitch_contour_raw = []
    
    # Analysis
    num_frames = 1 + int((len(y) - frame_length) / hop_length)
    
    for i in range(num_frames):
        start_idx = i * hop_length
        # Extract from filtered audio for detection
        frame = y_filtered[start_idx : start_idx + frame_length]
        
        rms = np.sqrt(np.mean(frame**2))
        
        if rms < amp_threshold:
            # Silence / Background Noise -> No Pitch
            pitch_contour_raw.append(0.0)
        else:
            if method == 'cepstrum':
                f0 = cepstrum_pitch(frame, sr)
            else:
                f0 = autocorrelation_pitch(frame, sr)
            pitch_contour_raw.append(f0)

    # Post-Processing
    # Remove random jumps (octave errors)
    pitch_contour_smooth = smooth_pitch_contour(np.array(pitch_contour_raw), window_size=5)
    
    # Synthesis
    y_shifted = np.zeros(len(y))
    window = np.hanning(frame_length)
    
    pitch_contour_target = []
    
    for i in range(num_frames):
        start_idx = i * hop_length
        current_f0 = pitch_contour_smooth[i]
        
        # Get original frame (full BW) for synthesis
        frame_orig = y[start_idx : start_idx + frame_length]
        
        if current_f0 > 50:
            target_f0 = get_nearest_note(current_f0)
            pitch_contour_target.append(target_f0)
            
            n_steps = 12 * np.log2(target_f0 / current_f0)
            
            # Limit shift to avoid extreme artifacts
            if abs(n_steps) > 3:
                n_steps = 0 # Likely detection error if too big
            
            # Phase Vocoder Shift
            if abs(n_steps) > 0.05:
                frame_tuned = librosa.effects.pitch_shift(frame_orig, sr=sr, n_steps=n_steps)
            else:
                frame_tuned = frame_orig
                
        else:
            pitch_contour_target.append(0)
            frame_tuned = frame_orig

        # Length Mismatches from pitch shifting
        if len(frame_tuned) != frame_length:
            if len(frame_tuned) > frame_length:
                frame_tuned = frame_tuned[:frame_length]
            else:
                frame_tuned = np.pad(frame_tuned, (0, frame_length - len(frame_tuned)))

        y_shifted[start_idx : start_idx + frame_length] += frame_tuned * window

    # Normalize to prevent clipping
    y_shifted = librosa.util.normalize(y_shifted)
    
    return y_shifted, pitch_contour_smooth, pitch_contour_target
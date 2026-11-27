import numpy as np
import scipy.signal
import scipy.ndimage

def bandpass_filter(audio, sr, f_min=80, f_max=1000):
    """
    Butterworth filter for vocal range, no rumble and high freq noise
    """
    sos = scipy.signal.butter(4, [f_min, f_max], btype='bandpass', fs=sr, output='sos')
    filtered = scipy.signal.sosfilt(sos, audio)
    return filtered

def center_clip(signal, threshold_percent=0.3):
    """
    Low-amplitude noise to zero, higher Autocorrelation accuracy
    """
    max_val = np.max(np.abs(signal))
    threshold = max_val * threshold_percent
    
    # [-threshold, threshold] range to 0
    clipped = np.where(np.abs(signal) < threshold, 0, signal)
    
    return clipped

def autocorrelation_pitch(audio_frame, sr, f_min=75, f_max=600):

    # 1. Remove DC offset
    audio_frame = audio_frame - np.mean(audio_frame)
    
    # 2. Center Clipping
    if np.max(np.abs(audio_frame)) < 1e-4:
        return 0.0
        
    clipped_frame = center_clip(audio_frame, threshold_percent=0.3)
    
    # 3. Autocorrelation
    corr = scipy.signal.correlate(clipped_frame, clipped_frame, mode='full')
    corr = corr[len(corr)//2:]
    
    # 4. Search Range
    min_lag = int(sr / f_max)
    max_lag = int(sr / f_min)
    
    if max_lag >= len(corr):
        max_lag = len(corr) - 1
        
    # 5. Peak Finding
    try:
        search_region = corr[min_lag:max_lag]
        if len(search_region) == 0:
            return 0.0
            
        peak_idx = np.argmax(search_region) + min_lag
        
        # Parabolic Interpolation
        if 0 < peak_idx < len(corr) - 1:
            alpha = corr[peak_idx - 1]
            beta = corr[peak_idx]
            gamma = corr[peak_idx + 1]
            denom = alpha - 2*beta + gamma
            if denom != 0:
                peak_idx = peak_idx + 0.5 * (alpha - gamma) / denom

        pitch_hz = sr / peak_idx
        return pitch_hz
    except Exception:
        return 0.0

def cepstrum_pitch(audio_frame, sr, f_min=75, f_max=600):

    # Hamming window
    windowed = audio_frame * np.hamming(len(audio_frame))
    
    spectrum = np.fft.rfft(windowed)
    log_spectrum = np.log(np.abs(spectrum) + 1e-10)
    cepstrum = np.abs(np.fft.irfft(log_spectrum))
    
    min_quef = int(sr / f_max)
    max_quef = int(sr / f_min)
    
    if max_quef >= len(cepstrum):
        max_quef = len(cepstrum) - 1
        
    try:
        search_region = cepstrum[min_quef:max_quef]
        if len(search_region) == 0:
            return 0.0
            
        peak_idx = np.argmax(search_region) + min_quef
        pitch_hz = sr / peak_idx
        return pitch_hz
    except ValueError:
        return 0.0

def get_nearest_note(f0):
    if f0 <= 0:
        return 0
    midi = 69 + 12 * np.log2(f0 / 440.0)
    nearest_midi = int(round(midi))
    target_hz = 440.0 * (2 ** ((nearest_midi - 69) / 12.0))
    return target_hz

def smooth_pitch_contour(pitch_array, window_size=5):
    return scipy.ndimage.median_filter(pitch_array, size=window_size)
import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import butter, lfilter


fm = 300  
fc = 1e6  
mu = 1  
noise_variance = 0.16
fs = 100 * fc  
duration = 0.1  


t = np.arange(0, duration, 1 / fs)
m_t = np.sin(2 * np.pi * fm * t)
Φm_t = (1 + mu * m_t) * np.cos(2 * np.pi * fc * t)

# AWGN noise
noise = np.random.normal(0, np.sqrt(noise_variance), len(Φm_t))
r_t = Φm_t + noise

mixed_signal = r_t * 2 * np.cos(2 * np.pi * fc * t)

nyquist = 0.5 * fs
cutoff_freq = 2 * fm  
# pre-warp the cutoff frequency
warped_cutoff = 2 * fs * np.tan(np.pi * cutoff_freq / fs)
normalized_cutoff = warped_cutoff / nyquist
b, a = butter(4, normalized_cutoff, btype='low', analog=False)  # Butterworth LPF

demodulated_m_t_2 = lfilter(b, a, mixed_signal)

demodulated_m_t_2 = demodulated_m_t_2 - demodulated_m_t_2.mean()

# FFT analysis
def amplitude_spectrum(signal, fs):
    fft_signal = np.fft.fft(signal)
    fft_signal = np.abs(fft_signal / len(signal))  # Normalize
    frequencies = np.fft.fftfreq(len(signal), 1 / fs)
    return frequencies, fft_signal  # Return all frequencies

freq_m, fft_m = amplitude_spectrum(m_t, fs)
freq_s, fft_s = amplitude_spectrum(Φm_t, fs)
freq_r, fft_r = amplitude_spectrum(r_t, fs)
freq_demod_2, fft_demod_2 = amplitude_spectrum(demodulated_m_t_2, fs)

# Plotting (Similar structure as before)
plt.figure(figsize=(14, 18))

# ... (Plots for m(t), Φm(t), r(t) and their spectra - same as before)

# Message Signal m(t)
plt.subplot(5, 2, 1)
plt.plot(t, m_t)
plt.xlim(0, duration)
plt.title('Message Signal m(t)')
plt.xlabel('Time (s)')
plt.ylabel('Amplitude')

# Amplitude Spectrum of m(t)
plt.subplot(5, 2, 2)
plt.plot(freq_m, fft_m)
plt.xlim(-4100, 4100)
plt.title('Amplitude Spectrum of m(t)')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

# Modulated Signal Φm(t)
plt.subplot(5, 2, 3)
plt.plot(t, Φm_t)
plt.xlim(0, duration)
plt.title('Modulated Signal Φm(t)')
plt.xlabel('Time (s)')
plt.ylabel('Amplitude')

# Amplitude Spectrum of Φm(t)
plt.subplot(5, 2, 4)
plt.plot(freq_s, fft_s)
plt.xlim(-2e6, 2e6)
plt.title('Amplitude Spectrum of Φm(t)')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

# Noisy Signal r(t)
plt.subplot(5, 2, 5)
plt.plot(t, r_t)
plt.xlim(0, duration)
plt.title('Noisy Signal r(t)')
plt.xlabel('Time (s)')
plt.ylabel('Amplitude')

# Amplitude Spectrum of r(t)
plt.subplot(5, 2, 6)
plt.plot(freq_r, fft_r)
plt.xlim(-2e6, 2e6)
plt.ylim(-0.005, 0.05)
plt.title('Amplitude Spectrum of r(t)')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

# Demodulated Signal
plt.subplot(5, 2, 7)
plt.plot(t, demodulated_m_t_2)
plt.xlim(0, duration)
plt.ylim(-1.1, 1.1)
plt.title('Demodulated Signal')
plt.xlabel('Time (s)')
plt.ylabel('Amplitude')

# Amplitude Spectrum of Demodulated Signal
plt.subplot(5, 2, 8)
plt.plot(freq_demod_2, fft_demod_2)
plt.xlim(-4100, 4100)
plt.ylim(-0.005, 0.05)
plt.title('Amplitude Spectrum of Demodulated Signal')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

# Zoomed-in plot

# Zoom around 0 Hz and 1 MHz for Φm(t)
plt.subplot(5, 2, 9)
plt.plot(freq_s, fft_s)
plt.xlim(0.995e6, 1.005e6)  # Adjust as needed for visibility
plt.title('Zoom around 1 MHz for Φm(t)')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

# Zoom around 0 Hz and 1 MHz for r(t)
plt.subplot(5, 2, 10)
plt.plot(freq_r, fft_r)
plt.xlim(0.995e6, 1.005e6)  # Adjust as needed for visibility
plt.title('Zoom around 1 MHz for r(t)')
plt.xlabel('Frequency (Hz)')
plt.ylabel('Magnitude')

plt.tight_layout()
plt.show()
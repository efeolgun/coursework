import numpy as np
import scipy.signal as signal
import soundfile as sf
import matplotlib.pyplot as plt

def demodulate_am_signal(signal_file, fs):

    modulated_signal = np.loadtxt(signal_file)

    frequencies = np.fft.fftfreq(len(modulated_signal), 1/fs)
    magnitude = np.abs(np.fft.fft(modulated_signal))

    # AM spectrum plot
    plt.plot(frequencies, magnitude)
    plt.xlim(0, 80000)
    plt.xlabel("Frequency (Hz)")
    plt.ylabel("Magnitude")
    plt.title("Signal Spectrum")
    plt.show()

    fc = 40000 # observed from the graph

    # demodulation
    t = np.arange(len(modulated_signal)) / fs
    carrier = np.cos(2 * np.pi * fc * t)
    demodulated_signal = modulated_signal * carrier

    # low-pass filter
    nyquist = 0.5 * fs
    post_filter_cutoff = 6200 / nyquist  
    b_post, a_post = signal.butter(9, post_filter_cutoff, btype='low')
    filtered_signal = signal.lfilter(b_post, a_post, demodulated_signal)

    # resample and normalize
    target_fs = 44100
    num_samples = int(len(filtered_signal) * target_fs / fs)
    resampled_signal = signal.resample(filtered_signal, num_samples)
    resampled_signal /= np.max(np.abs(resampled_signal))

    # save as MP3
    output_file = "demodulated_voice.mp3"
    sf.write(output_file, resampled_signal, target_fs, format='mp3')
    print(f"Demodulated signal saved as {output_file}")

signal_file = "Received_signal.txt"  # course-provided file, not included
fs = 176400

demodulate_am_signal(signal_file, fs)
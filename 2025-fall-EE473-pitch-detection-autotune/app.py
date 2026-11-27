import streamlit as st
import librosa
import librosa.display
import numpy as np
import matplotlib.pyplot as plt
import soundfile as sf
from autotuner import autotune_audio

st.set_page_config(page_title="Auto-Tuner", layout="wide")

st.title("🎵 Music Pitch Detection and Auto-Tuning ")
st.markdown("""
Efe Olgun, Mert Karahan  
**Instructions:** Upload a WAV file. Adjust the **Noise Gate** to ignore background hiss.
""")

# Sidebar Controls
st.sidebar.header("Parameters")
method = st.sidebar.selectbox("Detection Method", ["autocorrelation", "cepstrum"])
noise_gate = st.sidebar.slider("Noise Gate (dB)", -60, -10, -30, help="Signals below this volume are ignored.")
uploaded_file = st.sidebar.file_uploader("Upload Audio (WAV)", type=["wav"])

if uploaded_file is not None:
    # 1. Save temp file
    with open("temp_input.wav", "wb") as f:
        f.write(uploaded_file.getbuffer())
    
    try:
        # 2. Load
        y, sr = librosa.load("temp_input.wav", sr=None, duration=15)
        
        st.write(f"**Status:** Audio Loaded ({sr} Hz)")
        st.audio("temp_input.wav", format='audio/wav')
        
        # 3. Processing Trigger
        if st.sidebar.button("Run Auto-Tune"):
            with st.spinner("Analyzing and Tuning..."):
                
                # Call Pipeline
                y_tuned, pitch_orig, pitch_target = autotune_audio(
                    y, sr, 
                    method=method, 
                    silence_thresh_db=noise_gate
                )
                
                # Save Output
                sf.write("tuned_output.wav", y_tuned, sr)
                
                st.success("Tuning Complete")
                
                # --- VISUALIZATION ---
                col1, col2 = st.columns(2)
                
                # Plot 1: Pitch Contour
                with col1:
                    st.subheader("Pitch Correction")
                    fig, ax = plt.subplots(figsize=(10, 4))
                    times = np.arange(len(pitch_orig)) * (512/sr)
                    
                    # Filter out zeros
                    p_orig_plot = np.where(np.array(pitch_orig) > 0, pitch_orig, np.nan)
                    p_targ_plot = np.where(np.array(pitch_target) > 0, pitch_target, np.nan)
                    
                    ax.plot(times, p_orig_plot, '.', label="Detected Input", markersize=3, alpha=0.6)
                    ax.plot(times, p_targ_plot, '-', label="Corrected Output", color='orange', linewidth=2, alpha=0.8)
                    ax.set_ylabel("Frequency (Hz)")
                    ax.set_xlabel("Time (s)")
                    ax.set_ylim(50, 600)
                    ax.legend()
                    ax.grid(True, alpha=0.3)
                    st.pyplot(fig)
                
                # Plot 2: Spectrogram
                with col2:
                    st.subheader("Spectrogram (Tuned)")
                    fig2, ax2 = plt.subplots(figsize=(10, 4))
                    D_tuned = librosa.amplitude_to_db(np.abs(librosa.stft(y_tuned)), ref=np.max)
                    img = librosa.display.specshow(D_tuned, sr=sr, x_axis='time', y_axis='log', ax=ax2)
                    fig2.colorbar(img, ax=ax2, format="%+2.0f dB")
                    ax2.set_title("Corrected Audio Spectrum")
                    st.pyplot(fig2)

                st.write("### 🎧 Final Result")
                st.audio("tuned_output.wav", format='audio/wav')

    except Exception as e:
        st.error(f"An error occurred: {e}")
else:
    st.info("Upload a file to start.")
import numpy as np, soundfile as sf
from scipy.signal import fftconvolve
import matplotlib.pyplot as plt
plt.rcParams.update({'font.size':13,'axes.grid':True,'grid.alpha':0.3,'lines.linewidth':1.4})
def rir(room):
    e,fs=sf.read(f'emitted_white_noise_{room}.wav')
    r,_=sf.read(f'recorded_signal_{room}.wav')
    cc=fftconvolve(r,e[::-1],mode='full')
    coef=np.max(np.abs(cc))/np.sqrt(np.sum(e**2)*np.sum(r**2))
    cc/=np.sum(e**2); pk=np.argmax(np.abs(cc)); h=cc[pk:]; h/=np.max(np.abs(h))
    return h[:int(1.5*fs)],fs,coef
def edc(h):
    e=h**2; s=np.cumsum(e[::-1])[::-1]; s/=s[0]; return 10*np.log10(s+1e-12)
colors={'corridor':'#1f77b4','staircase':'#d62728'}
fig,ax=plt.subplots(1,2,figsize=(13,4.8))
for room in ['corridor','staircase']:
    h,fs,coef=rir(room); t=np.arange(len(h))/fs
    ax[0].plot(t,h+ (0 if room=='corridor' else 0),color=colors[room],alpha=.8,
               label=f'{room.capitalize()} (r={coef:.3f})')
    ax[1].plot(t,edc(h),color=colors[room],label=room.capitalize())
ax[0].set_xlim(0,0.4); ax[0].set_title('Experimental estimated RIR (cross-correlation)')
ax[0].set_xlabel('Time (s)'); ax[0].set_ylabel('Amplitude (norm.)'); ax[0].legend()
ax[1].axhspan(-6,0,alpha=0.12,color='red')
ax[1].annotate('noise floor only ~6 dB\nbelow direct peak',xy=(0.6,-5),xytext=(0.4,-25),
               arrowprops=dict(arrowstyle='->',color='red'),color='red',fontsize=11)
ax[1].set_xlim(0,1.2); ax[1].set_ylim(-40,2)
ax[1].set_title('Experimental energy decay - no usable dynamic range')
ax[1].set_xlabel('Time (s)'); ax[1].set_ylabel('Energy (dB)'); ax[1].legend()
plt.tight_layout(); plt.savefig('exp_diagnostic.png',dpi=150); plt.close()
print('saved exp_diagnostic.png')

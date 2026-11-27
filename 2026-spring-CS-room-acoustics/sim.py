import numpy as np, soundfile as sf
from scipy.signal import fftconvolve
import matplotlib.pyplot as plt
rng=np.random.default_rng(0)
plt.rcParams.update({'font.size':13,'axes.grid':True,'grid.alpha':0.3,'lines.linewidth':1.6})
fs=48000

# ---------- pipeline (same as used on experimental data) ----------
def schroeder_db(h):
    e=h**2
    edc=np.cumsum(e[::-1])[::-1]; edc/=edc[0]
    return 10*np.log10(edc+1e-15)
def fit_rt(db,a,b):
    i0=np.argmax(db<=a); i1=np.argmax(db<=b)
    t=np.arange(i0,i1)/fs
    s=np.polyfit(t,db[i0:i1],1)[0]
    return -60.0/s
def params(h):
    db=schroeder_db(h); e=h**2
    n50=int(.05*fs);n80=int(.08*fs);nd=int(.0025*fs)
    return dict(RT30=fit_rt(db,-5,-35),EDT=fit_rt(db,0,-10),
        C50=10*np.log10(e[:n50].sum()/e[n50:].sum()),
        C80=10*np.log10(e[:n80].sum()/e[n80:].sum()),
        DRR=10*np.log10(e[:nd].sum()/e[nd:].sum())), db

# ---------- synthetic RIR with known RT60 ----------
def make_rir(rt60,length=1.0):
    n=int(length*fs); t=np.arange(n)/fs
    k=6.908/rt60                      # amplitude decay for 60 dB over rt60
    h=rng.standard_normal(n)*np.exp(-k*t)
    h[0]+=3.0                         # strong direct impulse for DRR
    return h/np.max(np.abs(h))

RT_TRUE=0.8
h=make_rir(RT_TRUE)
est,db=params(h)
print('SIM true RT60=',RT_TRUE)
print('SIM estimated:',{k:round(v,3) for k,v in est.items()})

# Fig A: simulated RIR + EDC with fit
fig,ax=plt.subplots(1,2,figsize=(13,4.5))
t=np.arange(len(h))/fs
ax[0].plot(t,h,color='#2a9d8f'); ax[0].set_xlim(0,0.6)
ax[0].set_title('Simulated RIR (known RT60 = 0.80 s)')
ax[0].set_xlabel('Time (s)'); ax[0].set_ylabel('Amplitude')
ax[1].plot(t,db,color='#2a9d8f',label='Energy decay (Schroeder)')
i0=np.argmax(db<=-5);i1=np.argmax(db<=-35)
cf=np.polyfit(t[i0:i1],db[i0:i1],1)
ax[1].plot(t,np.polyval(cf,t),'--',color='#e76f51',label=f'T30 fit -> RT60={est["RT30"]:.2f} s')
ax[1].set_ylim(-65,2); ax[1].set_xlim(0,1.0)
ax[1].set_title('Schroeder Decay - parameter recovery')
ax[1].set_xlabel('Time (s)'); ax[1].set_ylabel('Energy (dB)'); ax[1].legend()
plt.tight_layout(); plt.savefig('sim_validation.png',dpi=150); plt.close()

# ---------- SNR sweep: white-noise measurement chain ----------
x=rng.standard_normal(int(5*fs))             # 5 s excitation
y_clean=fftconvolve(x,h)[:len(x)]
snrs=np.arange(40,-21,-5)
rt_est=[];coef=[]
for snr in snrs:
    p_sig=np.mean(y_clean**2)
    p_noise=p_sig/10**(snr/10)
    y=y_clean+rng.standard_normal(len(y_clean))*np.sqrt(p_noise)
    cc=fftconvolve(y,x[::-1],mode='full')/np.sum(x**2)
    pk=np.argmax(np.abs(cc)); hh=cc[pk:pk+int(1.0*fs)]; hh/=np.max(np.abs(hh))
    db2=schroeder_db(hh)
    rt_est.append(fit_rt(db2,-5,-35))
    coef.append(np.max(np.abs(fftconvolve(y,x[::-1],mode='full')))/np.sqrt(np.sum(x**2)*np.sum(y**2)))

fig,ax=plt.subplots(figsize=(9,5))
ax.axhline(RT_TRUE,ls='--',color='gray',label='True RT60 = 0.80 s')
ax.plot(snrs,rt_est,'o-',color='#264653',label='Estimated RT60')
ax.axvspan(-20,-25,alpha=0.15,color='red')
ax.set_xlabel('Measurement SNR (dB)'); ax.set_ylabel('Estimated RT60 (s)')
ax.set_title('Limit study: RT60 estimate vs SNR (white-noise cross-correlation)')
ax.invert_xaxis(); ax.legend()
ax.annotate('Experiment sat here\n(corr. coeff ~2.8% ≈ -30 dB)',
            xy=(-20,rt_est[-1]),xytext=(-5,max(rt_est)*0.7),
            arrowprops=dict(arrowstyle='->',color='red'),color='red',fontsize=11)
plt.tight_layout(); plt.savefig('sim_snr_sweep.png',dpi=150); plt.close()
print('SNR sweep RT60 estimates:',[round(v,2) for v in rt_est])
print('corr coeffs:',[round(c,3) for c in coef])

# ---------- cleaner limit study: noise-floor depth vs parameter accuracy ----------
def estimate_with_floor(h,floor_db):
    # model an estimated RIR: true RIR + flat noise floor at floor_db below direct peak
    pk=np.max(np.abs(h))
    n=rng.standard_normal(len(h))
    n*=pk*10**(floor_db/20)/np.std(n)
    return h+n
floors=np.arange(-60,-4,5)
rt=[];edt=[];c50=[]
for f in floors:
    hh=estimate_with_floor(h,f)
    p,_=params(hh)
    rt.append(p['RT30']);edt.append(p['EDT']);c50.append(p['C50'])
fig,ax=plt.subplots(figsize=(9.5,5))
ax.axhline(RT_TRUE,ls='--',color='gray',label='True RT60 = 0.80 s')
ax.plot(floors,rt,'o-',color='#264653',label='Estimated RT60 (T30)')
ax.plot(floors,edt,'s-',color='#e76f51',label='Estimated EDT')
ax.axvspan(-12,-4,alpha=0.15,color='red')
ax.annotate('Experimental floor\n(~ -6 dB, corridor)',xy=(-6,max(edt)*0.6),
            xytext=(-30,max(edt)*0.75),arrowprops=dict(arrowstyle='->',color='red'),
            color='red',fontsize=11)
ax.set_xlabel('RIR noise-floor depth below direct peak (dB)')
ax.set_ylabel('Estimated time (s)')
ax.set_title('Why the experiment fails: parameter error vs RIR noise floor')
ax.legend(); plt.tight_layout(); plt.savefig('sim_floor_sweep.png',dpi=150); plt.close()
print('floor sweep RT30:',[round(v,2) for v in rt])
print('floor sweep EDT :',[round(v,2) for v in edt])

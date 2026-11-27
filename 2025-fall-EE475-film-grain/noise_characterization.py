#!/usr/bin/env python3
"""
noise_characterization.py
Usage: python noise_characterization.py input_image.png outdir
Performs:
 - central-crop preprocessing
 - patch-based mean-variance fit (var = a*mean + b)
 - residual extraction (image - lowpass)
 - 2D PSD (log) and radial PSD
Saves: crop.png, residual.png, psd2d.npy, radial_psd.png and prints a,b.
"""
import sys, os
import numpy as np
from skimage import io, img_as_float, color, util
from scipy.ndimage import gaussian_filter
from numpy.fft import fft2, fftshift
import matplotlib.pyplot as plt

def main(inp, outdir):
    os.makedirs(outdir, exist_ok=True)
    img = img_as_float(io.imread(inp))
    # handle alpha if present
    if img.ndim==3 and img.shape[2]==4:
        img = img[...,:3]  # drop alpha
    if img.ndim==3:
        img = color.rgb2gray(img)
    # central crop
    h,w = img.shape
    crop = img[int(h*0.12):int(h*0.88), int(w*0.06):int(w*0.94)]
    center_crop = crop[int(0.15*crop.shape[0]):int(0.85*crop.shape[0]), int(0.15*crop.shape[1]):int(0.85*crop.shape[1])]
    io.imsave(os.path.join(outdir,'crop.png'), util.img_as_ubyte(center_crop))
    # patch mean-variance
    patch=32
    means=[]; vars=[]
    for i in range(0, center_crop.shape[0]-patch+1, patch):
        for j in range(0, center_crop.shape[1]-patch+1, patch):
            p = center_crop[i:i+patch, j:j+patch]
            means.append(p.mean()); vars.append(p.var())
    means = np.array(means); vars = np.array(vars)
    A = np.vstack([means, np.ones_like(means)]).T
    a,b = np.linalg.lstsq(A, vars, rcond=None)[0]
    print(f"Estimated var = a*mean + b ; a={a:.6f}, b={b:.6f}")
    # residual and PSD
    lowpass = gaussian_filter(center_crop, sigma=3.0)
    residual = center_crop - lowpass
    io.imsave(os.path.join(outdir,'residual.png'), util.img_as_ubyte(np.clip((residual - residual.min())/(residual.max()-residual.min()+1e-12),0,1)))
    F = fftshift(fft2(residual))
    psd = np.log1p(np.abs(F)**2)
    np.save(os.path.join(outdir,'psd2d.npy'), psd)
    # radial PSD
    cy,cx = np.array(psd.shape)//2
    y,x = np.indices(psd.shape)
    r = np.hypot(x-cx,y-cy).astype(int)
    rmax = min(cx,cy)
    radial = np.zeros(rmax)
    for rr in range(rmax):
        vals = psd[r==rr]
        radial[rr] = vals.mean() if vals.size>0 else 0
    radial = radial / (radial.max()+1e-12)
    plt.figure(figsize=(4,3)); plt.plot(radial[:rmax//2]); plt.title('Radial PSD (norm)'); plt.xlabel('Radius')
    plt.tight_layout(); plt.savefig(os.path.join(outdir,'radial_psd.png')); plt.close()
    print("Saved crop, residual, psd2d.npy and radial_psd.png to", outdir)

if __name__ == '__main__':
    if len(sys.argv)<3:
        print("Usage: python noise_characterization.py input_image.png outdir")
        sys.exit(1)
    main(sys.argv[1], sys.argv[2])

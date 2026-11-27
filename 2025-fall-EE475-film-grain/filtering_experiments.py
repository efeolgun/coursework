#!/usr/bin/env python3
"""
filtering_experiments.py
Usage: python filtering_experiments.py input_image.png outdir
Applies: Gaussian, Median, Frequency-domain Wiener (approx), Non-Local Means.
Saves images and prints simple no-GT metrics:
 - variance reduction (variance of image - lowpass)
 - edge preservation (sum of gradient magnitude after/before)
"""
import sys, os
import numpy as np
from skimage import io, img_as_float, color, util
from scipy.ndimage import gaussian_filter, median_filter
from numpy.fft import fft2, fftshift, ifft2, ifftshift
from skimage.restoration import denoise_nl_means, estimate_sigma
import matplotlib.pyplot as plt

def var_residual(img):
    lp = gaussian_filter(img, sigma=3.0)
    return ((img-lp)**2).mean()

def main(inp, outdir):
    os.makedirs(outdir, exist_ok=True)
    img = img_as_float(io.imread(inp))
    if img.ndim==3 and img.shape[2]==4:
        img = img[...,:3]
    if img.ndim==3:
        img = color.rgb2gray(img)
    h,w = img.shape
    crop = img[int(h*0.12):int(h*0.88), int(w*0.06):int(w*0.94)]
    center_crop = crop[int(0.15*crop.shape[0]):int(0.85*crop.shape[0]), int(0.15*crop.shape[1]):int(0.85*crop.shape[1])]
    io.imsave(os.path.join(outdir,'center_crop.png'), util.img_as_ubyte(center_crop))
    # filters
    g = gaussian_filter(center_crop, sigma=1.0)
    m = median_filter(center_crop, size=3)
    # frequency Wiener (approx): estimate signal and noise PSDs
    low = gaussian_filter(center_crop, sigma=3.0)
    Sxx = np.abs(fftshift(fft2(low)))**2
    Nxx = np.abs(fftshift(fft2(center_crop-low)))**2
    H = Sxx / (Sxx + Nxx + 1e-8)
    C = fftshift(fft2(center_crop))
    wf = np.real(ifft2(ifftshift(H * C)))
    wf = np.clip(wf, 0, 1)
    sigma_est = np.mean(estimate_sigma(center_crop, channel_axis=None))
    nlm = denoise_nl_means(center_crop, h=1.15*sigma_est, fast_mode=True, patch_size=5, patch_distance=6, channel_axis=None)
    io.imsave(os.path.join(outdir,'gaussian.png'), util.img_as_ubyte(g))
    io.imsave(os.path.join(outdir,'median.png'), util.img_as_ubyte(m))
    io.imsave(os.path.join(outdir,'wiener_freq.png'), util.img_as_ubyte(wf))
    io.imsave(os.path.join(outdir,'nlm.png'), util.img_as_ubyte(nlm))
    # metrics
    orig_var = var_residual(center_crop)
    rows=[]
    for name, out in [('gaussian',g),('median',m),('wiener',wf),('nlm',nlm)]:
        var_after = var_residual(out)
        # edge preservation
        gx,_ = np.gradient(center_crop); gy,_ = np.gradient(center_crop)
        grad_orig = np.sqrt(gx*gx + gy*gy).sum()
        gx2,_ = np.gradient(out); gy2,_ = np.gradient(out)
        grad_out = np.sqrt(gx2*gx2 + gy2*gy2).sum()
        edge_pres = grad_out / (grad_orig + 1e-12)
        rows.append((name, orig_var, var_after, (orig_var-var_after)/orig_var, edge_pres))
    print("filter,var_before,var_after,var_reduction,edge_preservation")
    for r in rows:
        print(",".join([str(x) for x in r]))
    print("Saved filtered outputs to", outdir)

if __name__ == '__main__':
    if len(sys.argv)<3:
        print("Usage: python filtering_experiments.py input_image.png outdir")
        sys.exit(1)
    main(sys.argv[1], sys.argv[2])

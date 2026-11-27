import numpy as np
import matplotlib.pyplot as plt

# QPSK constellation points
symbols = np.array([
    [-1/np.sqrt(2), -1/np.sqrt(2)],  # s0
    [-1/np.sqrt(2), +1/np.sqrt(2)],  # s1
    [+1/np.sqrt(2), -1/np.sqrt(2)],  # s2
    [+1/np.sqrt(2), +1/np.sqrt(2)]   # s3
])

# Number of symbols, prior probabilities, SNR values
N = 100000
priors = np.array([0.1, 0.2, 0.3, 0.4])
snr_db = np.array([-10, -5, 0, 5, 10, 15])
snr_linear = 10**(snr_db/10)

def generate_symbol(N, symbols, priors):
    """Generate N QPSK symbols according to prior probabilities"""
    indices = np.random.choice(4, size=N, p=priors)
    transmitted_symbols = symbols[indices]
    return transmitted_symbols, indices

def add_noise(symbols, snr_linear, case):
    """Add Gaussian noise to symbols"""
    if case == 1:
        # Equal variance
        sigma_I = np.sqrt(1 / (2 * snr_linear))
        sigma_Q = np.sqrt(1 / (2 * snr_linear))
    else:
        # Unequal variance
        sigma_I = np.sqrt(2 / (3 * snr_linear))
        sigma_Q = np.sqrt(1 / (3 * snr_linear))
    
    noise_I = np.random.normal(0, sigma_I, symbols.shape[0])
    noise_Q = np.random.normal(0, sigma_Q, symbols.shape[0])
    noise = np.column_stack([noise_I, noise_Q])
    
    received = symbols + noise
    return received, sigma_I, sigma_Q

def minimum_distance_detection(received, symbols):
    """MD: Choose constellation point with minimum Euclidean distance"""
    detected_indices = []
    for r in received:
        distances = np.sum((symbols - r)**2, axis=1)
        detected_indices.append(np.argmin(distances))
    return np.array(detected_indices)

def maximum_likelihood_detection(received, symbols, sigma_I, sigma_Q):
    """ML: Maximize p(y|x) assuming equal priors"""
    detected_indices = []
    for r in received:
        likelihoods = []
        for s in symbols:
            # Gaussian likelihood
            ll = -((r[0] - s[0])**2 / (2 * sigma_I**2)) - ((r[1] - s[1])**2 / (2 * sigma_Q**2))
            likelihoods.append(ll)
        detected_indices.append(np.argmax(likelihoods))
    return np.array(detected_indices)

def maximum_aposteriori_detection(received, symbols, sigma_I, sigma_Q, priors):
    """MAP: Maximize p(x|y) ∝ p(y|x)P(x)"""
    detected_indices = []
    for r in received:
        posteriors = []
        for i, s in enumerate(symbols):
            # Log likelihood + log prior
            ll = -((r[0] - s[0])**2 / (2 * sigma_I**2)) - ((r[1] - s[1])**2 / (2 * sigma_Q**2))
            posterior = ll + np.log(priors[i])
            posteriors.append(posterior)
        detected_indices.append(np.argmax(posteriors))
    return np.array(detected_indices)

def compute_mse(transmitted, detected_indices, symbols):
    """Compute Mean Squared Error"""
    detected = symbols[detected_indices]
    mse = np.mean(np.sum((detected - transmitted)**2, axis=1))
    return mse

# Main simulation
results = {
    'case1': {'MD': [], 'ML': [], 'MAP': []},
    'case2': {'MD': [], 'ML': [], 'MAP': []}
}

for case in [1, 2]:
    print(f"\nCase {case}:")
    
    for snr in snr_linear:
        # Generate symbols
        transmitted, true_indices = generate_symbol(N, symbols, priors)
        
        # Add noise
        received, sigma_I, sigma_Q = add_noise(transmitted, snr, case)
        
        # Detection
        md_indices = minimum_distance_detection(received, symbols)
        ml_indices = maximum_likelihood_detection(received, symbols, sigma_I, sigma_Q)
        map_indices = maximum_aposteriori_detection(received, symbols, sigma_I, sigma_Q, priors)
        
        # Compute MSE
        mse_md = compute_mse(transmitted, md_indices, symbols)
        mse_ml = compute_mse(transmitted, ml_indices, symbols)
        mse_map = compute_mse(transmitted, map_indices, symbols)
        
        results[f'case{case}']['MD'].append(mse_md)
        results[f'case{case}']['ML'].append(mse_ml)
        results[f'case{case}']['MAP'].append(mse_map)
        
        print(f"SNR = {10*np.log10(snr):.1f} dB: MD={mse_md:.6f}, ML={mse_ml:.6f}, MAP={mse_map:.6f}")

# Plotting
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(18, 8))

# Case 1: Equal Variance Noise
ax1.semilogy(snr_db, results['case1']['MD'], 'b-o', label='MD', markersize=10, linewidth=2.5, alpha=0.8)
ax1.semilogy(snr_db, results['case1']['ML'], 'r--s', label='ML', markersize=10, linewidth=2.5, alpha=0.8)
ax1.semilogy(snr_db, results['case1']['MAP'], 'g-.^', label='MAP', markersize=10, linewidth=2.5, alpha=0.8)
ax1.set_xlabel('SNR (dB)', fontsize=14)
ax1.set_ylabel('Mean Squared Error (MSE)', fontsize=14)
ax1.set_title('Case 1: Equal Variance Noise', fontsize=16)
ax1.grid(True, which='major', alpha=0.6)
ax1.legend(fontsize=12, loc='upper right')
ax1.set_xlim(-10, 15)
ax1.set_ylim(1e-5, 1)
ax1.set_box_aspect(1)

# Case 2: Unequal Variance Noise
ax2.semilogy(snr_db, results['case2']['MD'], 'b-o', label='MD', markersize=10, linewidth=2.5, alpha=0.8)
ax2.semilogy(snr_db, results['case2']['ML'], 'r--s', label='ML', markersize=10, linewidth=2.5, alpha=0.8)
ax2.semilogy(snr_db, results['case2']['MAP'], 'g-.^', label='MAP', markersize=10, linewidth=2.5, alpha=0.8)
ax2.set_xlabel('SNR (dB)', fontsize=14)
ax2.set_ylabel('Mean Squared Error (MSE)', fontsize=14)
ax2.set_title('Case 2: Unequal Variance Noise', fontsize=16)
ax2.grid(True, which='major', alpha=0.6)
ax2.legend(fontsize=12, loc='upper right')
ax2.set_xlim(-10, 15)
ax2.set_ylim(1e-5, 1)
ax2.set_box_aspect(1)

plt.tight_layout()
plt.savefig('qpsk_detection_results.png', dpi=300, bbox_inches='tight')
plt.show()

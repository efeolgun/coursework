% EE 573 Project 1 - Efe Olgun
%
% Part 1: PCA on all data, error vs d' (each class + overall), choose d*
% Part 2: FLD on the first d* PCA coefficients, pairwise separation matrix
%
% How to run:
% - data must be in a folder named "data" next to this file (data/class1.mat ... data/class50.mat), then just run Proj1
% - figures are saved as pdf in the same folder as this file

clear; close all; clc;

codeDir = fileparts(mfilename('fullpath'));
dataDir = fullfile(codeDir, 'data');
Nc = 50;                                    % number of classes

%% Load data
X = [];                                     % all samples, one per row
labels = [];                                % class of each sample
n = zeros(Nc, 1);                           % class sizes
for c = 1:Nc
    load(fullfile(dataDir, sprintf('class%d.mat', c)), 'vitData');
    n(c) = size(vitData, 1);
    X = [X; vitData];
    labels = [labels; c * ones(n(c), 1)];
end
[N, d] = size(X);
fprintf('N = %d samples, d = %d\n', N, d);

%% Part 1: PCA of all data
m = mean(X, 1);                             % sample mean (1 x d)
[V, L] = eig(cov(X));                       % eigenvectors / eigenvalues of cov
[lambda, idx] = sort(diag(L), 'descend');   % largest first
V = V(:, idx);                              % column i is e_i
A = (X - m) * V;                            % a_i = e_i' * (x - m) for every sample

% One component at a time and measure the error ||x - xhat||
Ecls = zeros(Nc, d-1);                      % Ecls(i, dp) = E_i(dp)
Xhat = repmat(m, N, 1);                     % with no component xhat = m
for dp = 1:d-1
    Xhat = Xhat + A(:, dp) * V(:, dp)';
    err = sqrt(sum((X - Xhat).^2, 2));      % error of every sample
    for c = 1:Nc
        Ecls(c, dp) = mean(err(labels == c));
    end
end
Eall = mean(Ecls, 1);                       % E(dp), average over classes

fprintf('rank of centered data = %d\n', rank(X - m));
for dp = [10 50 100 200]
    r = corrcoef(n, Ecls(:, dp));           % class size vs class error
    fprintf('d'' = %d: corr(n_i, E_i) = %.2f\n', dp, r(1, 2));
end
fprintf('E(1) = %.2f, E(50) = %.2f, E(100) = %.2f, E(505) = %.2g\n', ...
        Eall(1), Eall(50), Eall(100), Eall(505));

figure;
plot(1:d-1, Ecls');
hold on; xline(N-1, '--k', 'd'' = N-1 = 505');
xlabel('d'''); ylabel('E_i(d'')'); grid on;
title('Approximation error of each class');
exportgraphics(gcf, fullfile(codeDir, 'class_errors.pdf'));

% d*: smallest d' that keeps 90% of the variance (see report)
dstar = find(cumsum(lambda) / sum(lambda) >= 0.9, 1);
fprintf('d* = %d: E(d*) = %.2f, variance kept = %.1f%%\n', ...
        dstar, Eall(dstar), 100 * sum(lambda(1:dstar)) / sum(lambda));

figure;
plot(1:d-1, Eall, 'LineWidth', 1.5);
hold on; plot(dstar, Eall(dstar), 'ro', 'MarkerFaceColor', 'r');
xlabel('d'''); ylabel('E(d'')'); grid on;
title('Overall approximation error');
exportgraphics(gcf, fullfile(codeDir, 'overall_error.pdf'));

%% Part 2: FLD on the d*-dimensional PCA coefficients
Y = A(:, 1:dstar);                          % a = [a_1 ... a_d*] of every sample
mu = mean(Y, 1);                            % overall mean
M = zeros(Nc, dstar);                       % class means, one per row
Sw = zeros(dstar);                          % within-class scatter
Sb = zeros(dstar);                          % between-class scatter
for c = 1:Nc
    Yc = Y(labels == c, :);
    M(c, :) = mean(Yc, 1);                  % dim 1 matters for 1-sample classes
    Z = Yc - M(c, :);
    Sw = Sw + Z' * Z;
    v = M(c, :) - mu;
    Sb = Sb + n(c) * (v' * v);
end
fprintf('rank(Sb) = %d, rank(Sw) = %d\n', rank(Sb), rank(Sw));

% Columns of W: generalized eigenvectors of Sb w = lambda Sw w
[Vf, Lf] = eig(Sb, Sw);
[lamF, idx] = sort(diag(Lf), 'descend');
k = Nc - 1;                                 % at most Nc-1 nonzero eigenvalues
W = Vf(:, idx(1:k));                        % d* x (Nc-1)
fprintf('W is %d x %d\n', size(W, 1), size(W, 2));
fprintf('largest eigenvalues: %s\n', mat2str(lamF(1:5)', 4));
fprintf('eigenvalues 49 and 50: %.4g, %.2g\n', lamF(k), lamF(k+1));

% Pairwise separation term of J(W) = trace((W'SwW)^-1 W'SbW)
Mp = M * W;                                 % projected class means
Swp = W' * Sw * W;                          % projected within-class scatter
Dsep = zeros(Nc);
pairs = [];
for i = 1:Nc
    for j = i+1:Nc
        dm = (Mp(i, :) - Mp(j, :))';
        Dsep(i, j) = dm' * (Swp \ dm);
        Dsep(j, i) = Dsep(i, j);
        pairs = [pairs; i, j, Dsep(i, j)];
    end
end

% Check: weighted sum of the pair terms gives J(W)
Jpairs = sum(sum((n * n') .* Dsep)) / (2 * N);
Jtrace = trace(Swp \ (W' * Sb * W));
fprintf('J from pairs = %.4f, trace form = %.4f, sum of eigenvalues = %.4f\n', ...
        Jpairs, Jtrace, sum(lamF(1:k)));

pairs = sortrows(pairs, 3);
disp('Least separated pairs (i, j, value):'); disp(pairs(1:10, :));
disp('Most separated pairs (i, j, value):');  disp(pairs(end-9:end, :));

figure;
imagesc(Dsep); axis square; colorbar;
xlabel('class j'); ylabel('class i');
title('Pairwise separation in the FLD space');
exportgraphics(gcf, fullfile(codeDir, 'separation_matrix.pdf'));
% EE 573 Project 2 - Efe Olgun
%
% Each class is modeled with a Gaussian mixture with K = 1, 2 or 4 components
% K = 1: mean and covariance straight from the data, K = 2 and 4: EM
% A test sample goes to the class with the highest log-likelihood
% Sets 1-3 of each class are used for training, the rest for testing
%
% How to run:
% - the class folders (apples, caps, ...) must be in a folder named "data" next
%   to this file, then just run Proj2
% - the figure is saved as pdf in the same folder as this file

clear; close all; clc;

codeDir = fileparts(mfilename('fullpath'));
dataDir = fullfile(codeDir, 'data');
classes = {'apples', 'caps', 'cereal_boxes', 'coffee_mugs', 'soda_cans'};
Nc = numel(classes);                        % number of classes
Ks = [1 2 4];                               % number of components to try

opt.epsilon = 0.01;                         % epsilon * I is added to every covariance
opt.tol = 1e-6;                             % stop when the LL gain < tol * |LL|
opt.maxIter = 500;                          % or after 500 iterations
opt.nRuns = 10;                             % EM runs per class, the best LL is kept
opt.init = 'k-means';                       % 'k-means' or 'random'

%% Load data
Xtrain = []; ytrain = [];                   % training samples and their class
Xtest = []; ytest = [];                     % test samples and their class
for c = 1:Nc
    files = dir(fullfile(dataDir, classes{c}, '*.txt'));
    names = sort({files.name});             % set 1, 2, 3, ...
    for s = 1:numel(names)
        A = readmatrix(fullfile(dataDir, classes{c}, names{s}), ...
                       'FileType', 'text', 'NumHeaderLines', 1);
        X = A(:, end-1023:end);             % first two columns are "<index> -"
        if s <= 3
            Xtrain = [Xtrain; X];
            ytrain = [ytrain; c * ones(size(X, 1), 1)];
        else
            Xtest = [Xtest; X];
            ytest = [ytest; c * ones(size(X, 1), 1)];
        end
    end
end
fprintf('training: %s, test: %s samples per class\n', ...
        mat2str(accumarray(ytrain, 1)'), mat2str(accumarray(ytest, 1)'));

%% PCA on the training data, the same features are used for every K
m = mean(Xtrain, 1);                        % training mean (1 x d)
[V, L] = eig(cov(Xtrain));
[lambda, idx] = sort(diag(L), 'descend');   % largest first
V = V(:, idx);
dstar = find(cumsum(lambda) / sum(lambda) >= 0.9, 1);   % keeps 90% of the variance
Ytrain = (Xtrain - m) * V(:, 1:dstar);
Ytest = (Xtest - m) * V(:, 1:dstar);
fprintf('d* = %d\n', dstar);

%% Train and test with K = 1, 2, 4
prec = zeros(Nc, 3);                        % precision of each class, one column per K
rec = zeros(Nc, 3);                         % recall of each class
for iK = 1:3
    K = Ks(iK);
    rng(0);
    tic; models = trainModels(Ytrain, ytrain, K, opt); tTrain = toc;
    tic; yhat = classify(Ytest, models); tTest = toc;

    C = accumarray([ytest yhat], 1, [Nc Nc]);   % confusion matrix, rows are true classes
    TP = diag(C);
    FP = sum(C, 1)' - TP;
    FN = sum(C, 2) - TP;
    prec(:, iK) = TP ./ (TP + FP);
    prec(TP + FP == 0, iK) = 0;             % class never predicted
    rec(:, iK) = TP ./ (TP + FN);

    fprintf('\nK = %d: %d parameters per class, training %.1f s, test %.2f s\n', ...
            K, K * (dstar + dstar * (dstar + 1) / 2) + K - 1, tTrain, tTest);
    for c = 1:Nc
        fprintf('%-13s iterations %2d, final LL %.1f\n', ...
                classes{c}, numel(models(c).LL) - 1, models(c).LL(end));
    end
    fprintf('accuracy %.4f, precision %.4f, recall %.4f\n', ...
            sum(TP) / numel(ytest), mean(prec(:, iK)), mean(rec(:, iK)));
    disp(C);
end
disp('precision (columns: K = 1, 2, 4)'); disp(prec);
disp('recall (columns: K = 1, 2, 4)'); disp(rec);

%% Initialization: random means vs k-means, one EM run for each of 10 seeds
figure('Position', [100 100 900 330]);
for K = [2 4]
    for method = {'random', 'k-means'}
        o = opt; o.nRuns = 1; o.init = method{1};
        LLperN = zeros(10, Nc);             % final LL / N of each seed and class
        iters = zeros(10, Nc);              % number of EM iterations
        acc = zeros(10, 1);                 % test accuracy of each seed
        Csum = zeros(Nc);                   % confusion matrices of the 10 seeds added up
        for seed = 1:10
            rng(seed);
            models = trainModels(Ytrain, ytrain, K, o);
            for c = 1:Nc
                LLperN(seed, c) = models(c).LL(end) / sum(ytrain == c);
                iters(seed, c) = numel(models(c).LL) - 1;
            end
            yhat = classify(Ytest, models);
            acc(seed) = mean(yhat == ytest);
            Csum = Csum + accumarray([ytest yhat], 1, [Nc Nc]);
        end
        fprintf('K = %d, %-7s LL/N mean %s std %s, iterations %.1f (max %d), accuracy %.4f-%.4f\n', ...
                K, method{1}, mat2str(mean(LLperN), 4), mat2str(std(LLperN), 2), ...
                mean(iters(:)), max(iters(:)), min(acc), max(acc));
        [t, p] = find(Csum - diag(diag(Csum)));   % wrong (true, predicted) pairs
        for e = 1:numel(t)
            fprintf('    %s classified as %s: %d (over 10 seeds)\n', ...
                    classes{t(e)}, classes{p(e)}, Csum(t(e), p(e)));
        end
        if K == 4                           % LL curves of the last seed
            subplot(1, 2, 1 + strcmp(method{1}, 'k-means'));
            for c = 1:Nc
                plot(0:numel(models(c).LL) - 1, models(c).LL / sum(ytrain == c), '.-');
                hold on;
            end
            xlabel('iteration'); ylabel('log-likelihood / N'); grid on;
            title(sprintf('K = 4, %s initialization', method{1}));
        end
    end
end
legend(classes, 'Interpreter', 'none', 'Location', 'east');
exportgraphics(gcf, fullfile(codeDir, 'em_convergence.pdf'));

%% Functions
function models = trainModels(Y, y, K, opt)
% One model per class. For K > 1, EM is run nRuns times and the best LL is kept
for c = 1:max(y)
    X = Y(y == c, :);
    if K == 1
        mu = mean(X, 1);
        S = cov(X, 1) + opt.epsilon * eye(size(X, 2));
        models(c) = struct('w', 1, 'mu', mu, 'S', S, 'LL', sum(mixLogLik(X, 1, mu, S)));
        continue
    end
    bestLL = -inf;
    for r = 1:opt.nRuns
        [w, mu, S] = initMixture(X, K, opt);
        [w, mu, S, LL] = runEM(X, w, mu, S, opt);
        if LL(end) > bestLL
            bestLL = LL(end);
            models(c) = struct('w', w, 'mu', mu, 'S', S, 'LL', LL);
        end
    end
end
end

function [w, mu, S] = initMixture(X, K, opt)
% Starting weights w, means mu (K x d) and covariances S (d x d x K)
[N, d] = size(X);
if strcmp(opt.init, 'random')               % K random samples as the means
    w = ones(1, K) / K;
    mu = X(randperm(N, K), :);
    S = repmat(cov(X, 1) + opt.epsilon * eye(d), 1, 1, K);
    return
end
% k-means++: each new center is likely to be far from the ones already picked
mu = X(randi(N), :);
for k = 2:K
    D = min(sqDist(X, mu), [], 2);          % squared distance to the nearest center
    mu(k, :) = X(find(rand * sum(D) < cumsum(D), 1), :);
end
% k-means
for it = 1:100
    [~, idx] = min(sqDist(X, mu), [], 2);   % nearest center of every sample
    old = mu;
    for k = 1:K
        mu(k, :) = mean(X(idx == k, :), 1);
    end
    if isequal(mu, old), break; end
end
% weight, mean and covariance of each cluster
w = zeros(1, K);
S = zeros(d, d, K);
for k = 1:K
    w(k) = sum(idx == k) / N;
    S(:, :, k) = cov(X(idx == k, :), 1) + opt.epsilon * eye(d);
end
end

function [w, mu, S, LL] = runEM(X, w, mu, S, opt)
% LL(t) is the log-likelihood after t-1 iterations
[N, d] = size(X);
K = numel(w);
[logp, gam] = mixLogLik(X, w, mu, S);
LL = sum(logp);
for it = 1:opt.maxIter
    % M-step
    Nk = sum(gam, 1);
    w = Nk / N;
    for k = 1:K
        mu(k, :) = gam(:, k)' * X / Nk(k);
        Z = X - mu(k, :);
        S(:, :, k) = (Z .* gam(:, k))' * Z / Nk(k) + opt.epsilon * eye(d);
    end
    % E-step
    [logp, gam] = mixLogLik(X, w, mu, S);
    LL(end+1) = sum(logp);
    if LL(end) - LL(end-1) < opt.tol * abs(LL(end)), break; end
end
end

function [logp, gam] = mixLogLik(X, w, mu, S)
% logp(n) = log p(x_n) under the mixture, gam(n, k) = responsibility gamma_nk
K = numel(w);
A = zeros(size(X, 1), K);                   % A(n, k) = log(w_k) + log N(x_n | mu_k, S_k)
for k = 1:K
    A(:, k) = log(w(k)) + logGauss(X, mu(k, :), S(:, :, k));
end
Amax = max(A, [], 2);
logp = Amax + log(sum(exp(A - Amax), 2));   % subtract the max so exp does not underflow
gam = exp(A - logp);
end

function lp = logGauss(X, mu, S)
% log N(x | mu, S) for every row of X, with the Cholesky factor S = R'R
d = size(X, 2);
R = chol(S);
Z = (X - mu) / R;
lp = -0.5 * sum(Z.^2, 2) - sum(log(diag(R))) - 0.5 * d * log(2 * pi);
end

function D = sqDist(X, C)
% squared distance of every row of X to every row of C
D = sum(X.^2, 2) + sum(C.^2, 2)' - 2 * X * C';
end

function yhat = classify(Y, models)
% score of class i = log p(y | class i), the largest one wins
scores = zeros(size(Y, 1), numel(models));
for c = 1:numel(models)
    scores(:, c) = mixLogLik(Y, models(c).w, models(c).mu, models(c).S);
end
[~, yhat] = max(scores, [], 2);
end

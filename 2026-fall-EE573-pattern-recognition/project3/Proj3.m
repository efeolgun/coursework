% EE 573 Project 3 - Efe Olgun
%
% Parzen window estimates of p(x | w_i) with Gaussian kernels for 5 pairs (n, sigma)
% Convergence: fidelity between two estimates from disjoint subsets with the same (n, sigma)
% Classification of the test samples with each estimate and with the k-NN rule (K = 1, 5)
% Sets 1-3 of each class are used for training, the rest for testing
%
% How to run:
% - the class folders (apples, caps, ...) must be in a folder named "data" next to this file, then just run Proj3
% - all results are printed in the Command Window

clear; close all; clc;
rng(0);                                     % random subsets and fidelity points

codeDir = fileparts(mfilename('fullpath'));
dataDir = fullfile(codeDir, 'data');
classes = {'apples', 'caps', 'cereal_boxes', 'coffee_mugs', 'soda_cans'};
Nc = numel(classes);                        % number of classes
ns = [50 100 200 400 800];                  % subset sizes n
sigmas = 80 ./ sqrt(ns);                    % sigma_n = h_1 / sqrt(n) with h_1 = 80

% Load data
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

% PCA on the training data, as in Project 2
m = mean(Xtrain, 1);                        % training mean (1 x d)
[V, L] = eig(cov(Xtrain));
[lambda, idx] = sort(diag(L), 'descend');   % largest first
V = V(:, idx);
dstar = find(cumsum(lambda) / sum(lambda) >= 0.9, 1);   % keeps 90% of the variance
Ytrain = (Xtrain - m) * V(:, 1:dstar);
Ytest = (Xtest - m) * V(:, 1:dstar);
fprintf('d* = %d, variance kept %.2f%%, feature standard deviations %.2f to %.2f\n', ...
        dstar, 100 * sum(lambda(1:dstar)) / sum(lambda), sqrt(lambda(dstar)), sqrt(lambda(1)));

% Two disjoint random subsets of each class
subsets = cell(Nc, 1);                      % first 800 rows = subset A, last 800 = subset B
for c = 1:Nc
    Yc = Ytrain(ytrain == c, :);
    subsets{c} = Yc(randperm(size(Yc, 1), 2 * ns(end)), :);
end

% Convergence: fidelity between the estimates from subsets A and B
F = zeros(Nc, 5);
for c = 1:Nc
    for k = 1:5
        A = subsets{c}(1:ns(k), :);                     % first n of subset A
        B = subsets{c}(ns(end) + (1:ns(k)), :);         % first n of subset B
        F(c, k) = fidelity(A, B, sigmas(k));
    end
end
disp('fidelity between A and B (rows: classes, columns: n = 50 ... 800)'); disp(F);

% Classification with the Parzen estimates from subset A (equal priors)
prec = zeros(Nc, 7);                        % columns: sigma_1 ... sigma_5, K = 1, K = 5
rec = zeros(Nc, 7);
for k = 1:5
    scores = zeros(size(Ytest, 1), Nc);     % log p_n(x | w_i)
    for c = 1:Nc
        scores(:, c) = logParzen(Ytest, subsets{c}(1:ns(k), :), sigmas(k));
    end
    [~, yhat] = max(scores, [], 2);
    fprintf('Parzen, n = %d, sigma = %.2f\n', ns(k), sigmas(k));
    [prec(:, k), rec(:, k)] = evaluate(ytest, yhat, Nc);
end

% k-NN rule with all training samples, Euclidean distance
[~, near] = mink(sqDist(Ytest, Ytrain), 5, 2);   % 5 nearest, nearest first
labels = ytrain(near);                      % their classes
disp('k-NN, K = 1'); [prec(:, 6), rec(:, 6)] = evaluate(ytest, labels(:, 1), Nc);
disp('k-NN, K = 5'); [prec(:, 7), rec(:, 7)] = evaluate(ytest, mode(labels, 2), Nc);   % majority vote
disp('precision (columns: sigma_1 ... sigma_5, K = 1, K = 5)'); disp(prec);
disp('recall'); disp(rec);

function lp = logParzen(X, S, sigma)
% log p_n(x) for every row of X, Gaussian kernels of width sigma on the rows of S
[n, d] = size(S);
A = -sqDist(X, S) / (2 * sigma^2);          % log of each kernel without its constant
Amax = max(A, [], 2);
lp = Amax + log(sum(exp(A - Amax), 2)) - log(n) - d / 2 * log(2 * pi * sigma^2);
end

function F = fidelity(S1, S2, sigma)
% F = integral of sqrt(p1 p2), estimated with 2000 points drawn from (p1 + p2) / 2
d = size(S1, 2);
Z = [S1(randi(size(S1, 1), 1000, 1), :); S2(randi(size(S2, 1), 1000, 1), :)] ...
    + sigma * randn(2000, d);               % half from p1, half from p2
l1 = logParzen(Z, S1, sigma);
l2 = logParzen(Z, S2, sigma);
lmax = max(l1, l2);
lm = lmax + log((exp(l1 - lmax) + exp(l2 - lmax)) / 2);   % log of (p1 + p2) / 2
F = mean(exp((l1 + l2) / 2 - lm));          % mean of sqrt(p1 p2) / m
end

function [prec, rec] = evaluate(ytest, yhat, Nc)
% precision and recall of each class, the confusion matrix is printed
C = accumarray([ytest yhat], 1, [Nc Nc]);   % rows are true classes, columns predicted
disp(C);
TP = diag(C);
prec = TP ./ sum(C, 1)';
prec(sum(C, 1)' == 0) = 0;                  % class never predicted
rec = TP ./ sum(C, 2);
end

function D = sqDist(X, C)
% squared distance of every row of X to every row of C
D = sum(X.^2, 2) + sum(C.^2, 2)' - 2 * X * C';
end

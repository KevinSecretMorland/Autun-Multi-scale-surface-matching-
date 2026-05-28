function [best_R, best_t, best_error, best_aligned, best_start] = ...
    slidingICP2D(source, target, window_size, step, max_iter)
% =========================================================================
% SLIDING ICP 2D
%
% Cherche automatiquement l'endroit du target où le source "colle" le mieux.
%
% Principe :
%   - on fait glisser une fenêtre sur le contour cible
%   - ICP local sur chaque portion
%   - on garde la meilleure correspondance
%
% Entrées :
%   source       : Nx2 fragment à placer
%   target       : Mx2 contour global
%   window_size  : taille de la portion cible testée
%   step         : pas de déplacement de la fenêtre
%   max_iter     : itérations ICP
%
% Sorties :
%   best_R        : meilleure rotation
%   best_t        : meilleure translation
%   best_error    : erreur RMS minimale
%   best_aligned  : source aligné
%   best_start    : index début meilleure fenêtre
%
% =========================================================================

best_error = inf;

best_R = eye(2);
best_t = [0;0];
best_aligned = source;
best_start = 1;

Ntarget = size(target,1);

for start_idx = 1:step:(Ntarget-window_size)

    %% Portion locale du contour cible
    local_target = target(start_idx:start_idx+window_size-1,:);

    %% ICP local
    [R, t, aligned, err] = localICP(source, local_target, max_iter);

    final_error = err(end);

    %% Meilleure solution
    if final_error < best_error

        best_error = final_error;
        best_R = R;
        best_t = t;
        best_aligned = aligned;
        best_start = start_idx;

    end

end

fprintf('Meilleure erreur : %f\n', best_error);
fprintf('Meilleure fenêtre : %d\n', best_start);

end


% =========================================================================
% ICP LOCAL
% =========================================================================
function [R, t, aligned_pts, errors] = localICP(source, target, max_iter)

aligned_pts = source;

R = eye(2);
t = [0;0];

errors = [];

for iter = 1:max_iter

    %% Nearest neighbors
    idx = knnsearch(target, aligned_pts);

    matched = target(idx,:);

    %% Centroïdes
    cs = mean(aligned_pts,1);
    ct = mean(matched,1);

    %% Centrage
    X = aligned_pts - cs;
    Y = matched - ct;

    %% SVD
    H = X' * Y;

    [U,~,V] = svd(H);

    R_iter = V * U';

    if det(R_iter) < 0
        V(:,2) = -V(:,2);
        R_iter = V * U';
    end

    %% Translation
    t_iter = ct' - R_iter * cs';

    %% Transformation
    aligned_pts = (R_iter * aligned_pts')' + t_iter';

    %% Accumulation
    R = R_iter * R;
    t = R_iter * t + t_iter;

    %% RMS
    d = matched - aligned_pts;

    rms = sqrt(mean(sum(d.^2,2)));

    errors(end+1) = rms;

end

end
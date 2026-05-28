function [R, t, aligned_pts, errors] = icp2D(source, target, max_iter, tol)
% ICP 2D simple
%
% Entrées :
%   source    : Nx2 nuage source
%   target    : Mx2 nuage cible
%   max_iter  : nombre max d'itérations
%   tol       : tolérance d'arrêt
%
% Sorties :
%   R           : matrice de rotation finale 2x2
%   t           : vecteur translation final 2x1
%   aligned_pts : source aligné
%   errors      : erreur RMS à chaque itération
%
% Exemple :
% [R,t,aligned,err] = icp2D(src, tgt, 100, 1e-6);

if nargin < 3
    max_iter = 50;
end

if nargin < 4
    tol = 1e-6;
end

% Initialisation
aligned_pts = source;

R = eye(2);
t = zeros(2,1);

errors = [];

prev_error = inf;

for iter = 1:max_iter

    %% 1. Recherche des plus proches voisins
    idx = knnsearch(target, aligned_pts);

    matched_target = target(idx,:);

    %% 2. Calcul des centroïdes
    centroid_src = mean(aligned_pts,1);
    centroid_tgt = mean(matched_target,1);

    %% 3. Centrage
    src_centered = aligned_pts - centroid_src;
    tgt_centered = matched_target - centroid_tgt;

    %% 4. Calcul rotation (SVD)
    H = src_centered' * tgt_centered;

    [U,~,V] = svd(H);

    R_iter = V * U';

    % Correction réflexion
    if det(R_iter) < 0
        V(:,end) = -V(:,end);
        R_iter = V * U';
    end

    %% 5. Translation
    t_iter = centroid_tgt' - R_iter * centroid_src';

    %% 6. Application transformation
    aligned_pts = (R_iter * aligned_pts')' + t_iter';

    %% 7. Accumulation transformation globale
    R = R_iter * R;
    t = R_iter * t + t_iter;

    %% 8. Calcul erreur RMS
    diff = matched_target - aligned_pts;
    rms_error = sqrt(mean(sum(diff.^2,2)));

    errors(end+1) = rms_error;

    %% 9. Critère arrêt
    if abs(prev_error - rms_error) < tol
        fprintf('Convergence atteinte à l''itération %d\n', iter);
        break;
    end

    prev_error = rms_error;

end

end
function [psnrValue, mseValue] = psnrPointCloud(P, Q, cv, mode)
% PSNRPOINTCLOUD  Calcule le PSNR entre deux nuages de points 3D.
%
%   [psnrValue, mseValue] = psnrPointCloud(P, Q, mode)
%
%   Entrées :
%       P, Q : matrices Nx3 représentant les nuages de points.
%       mode : 'ordered' (correspondance directe) ou 'nn' (plus proche voisin).
%
%   Sorties :
%       psnrValue : valeur du PSNR (en dB)
%       mseValue  : erreur quadratique moyenne
%
%   Exemple :
%       [psnrVal, mse] = psnrPointCloud(P, Q, 'nn');

    if nargin < 3
        mode = 'ordered';
    end

    % Vérifie la taille
    if size(P,2) ~= 3 || size(Q,2) ~= 3
        error('Les nuages doivent être Nx3.');
    end

    if strcmp(mode, 'ordered')
        if size(P,1) ~= size(Q,1)
            error('Les deux nuages doivent avoir le même nombre de points en mode ''ordered''.');
        end
        diffs = P - Q;
        mseValue = mean(sum(diffs.^2, 2));

    elseif strcmp(mode, 'nn')
        % Mode nearest neighbor
        Mdl = KDTreeSearcher(Q);
        [~, dists] = knnsearch(Mdl, P);
        mseValue = mean(dists.^2);

    else
        error('Mode inconnu. Utilise ''ordered'' ou ''nn''.');
    end

    % Calcul de la diagonale du nuage original (plage spatiale)
    mins = min(P, [], 1);
    maxs = max(P, [], 1);
    diagLen = norm(maxs - mins);

    % Calcul PSNR
    if mseValue == 0
        psnrValue = Inf;
    else
        psnrValue = 10 * log10((cv^2) / mseValue);
    end
end
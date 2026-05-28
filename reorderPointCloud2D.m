% Supposons que ton nuage de points est dans une matrice Nx2 : points
% Exemple :
% points = [x1, y1; x2, y2; ... ; xN, yN];

function ordered_points = reorderPointCloud2D(points)

    N = size(points, 1);
    ordered_points = zeros(N, 2); % pour stocker les points réordonnés
    visited = false(N, 1);        % pour éviter de repasser sur les mêmes
    ordered_points(1, :) = points(1, :); % commence par le premier point
    visited(1) = true;
    current_idx = 1;

    for i = 2:N
        current_point = ordered_points(i-1, :);
        
        % Calcule la distance à tous les points non encore visités
        diffs = points(~visited, :) - current_point;
        dists = sqrt(sum(diffs.^2, 2));

        % Trouve l'indice local du plus proche point non visité
        [~, min_idx_local] = min(dists);

        % Convertit l'indice local en indice global
        idx_candidates = find(~visited);
        next_idx = idx_candidates(min_idx_local);

        % Ajoute ce point à la liste ordonnée
        ordered_points(i, :) = points(next_idx, :);
        visited(next_idx) = true;
    end
end
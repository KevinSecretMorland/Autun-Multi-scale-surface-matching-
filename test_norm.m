% Étape 2 : Propagation des normales vers les points intérieurs
% On utilise les normales orientées des points de l'enveloppe convexe comme base.
% Identifiez les points qui ne sont pas sur l'enveloppe convexe
is_on_hull = false(size(points, 1), 1);
is_on_hull(k) = true; % Les indices de l'enveloppe convexe
queue = k;            % Commencez avec les indices de l'enveloppe convexe
processed = is_on_hull; % Marquer les points déjà traités
% Propagation des normales
while ~isempty(queue)
idx_current = queue(1); % Point courant
queue(1) = [];          % Supprimez de la file
% Trouver les voisins proches du point courant (kNN)
dists = vecnorm(points - points(idx_current, :), 2, 2); % Distances aux autres points
[~, idx_neighbors] = sort(dists); % Trouver les plus proches
idx_neighbors = idx_neighbors(2:11); % Prenez les 10 voisins (excluant lui-même)
idx_neighbors = idx_neighbors(idx_neighbors<=length(normales));
% Vérifiez et orientez les normales des voisins
for i = 1:length(idx_neighbors)
idx_neighbor = idx_neighbors(i);
% Si ce voisin n'a pas encore été traité
if ~processed(idx_neighbor)
% Vérifier l'alignement des normales (produit scalaire)
if dot(normales(idx_current, :), normales(idx_neighbor, :)) < 0
normales(idx_neighbor, :) = -normales(idx_neighbor, :); % Inverser
end
% Marquez ce voisin comme traité et ajoutez-le à la file
processed(idx_neighbor) = true;
queue = [queue; idx_neighbor];
end
end
end
% Visualisation (optionnelle)
figure;
hold on; axis equal;
plot(points(:, 1), points(:, 2),'b'); % Nuage de points
quiver(points(:, 1), points(:, 2), normales(:, 1), normales(:, 2), 0.5, 'r'); % Normales signées
title('Propagation des normales vers les points intérieurs');
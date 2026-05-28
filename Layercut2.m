function [Ring_X, Ring_Y, Ring_Z, Ring] = Layercut2(pc, dz)

   % Charger ou créer un nuage de points
% pc = pcread('exemple.ply'); % ou autre fichier .pcd/.ply/.xyz
% pc = pointCloud(rand(1000,3)); % exemple de nuage aléatoire

% Paramètres de découpe
zMin = min(pc.Location(:,3));  % coordonnée Z minimale
zMax = max(pc.Location(:,3));  % coordonnée Z maximale
% dz = 1.0;                      % épaisseur d'une tranche (en unités du nuage)

% Boucle sur les tranches
zEdges = zMin:dz:zMax;
for i = 1:length(zEdges)-1
    zLow = zEdges(i);
    zHigh = zEdges(i+1);

    % Filtrer les points dans la tranche zLow <= Z < zHigh
    indices = find(pc.Location(:,3) >= zLow & pc.Location(:,3) < zHigh);
    pointsInSlice = pc.Location(indices, :);

    % Si des points sont présents, créer une tranche
    if ~isempty(pointsInSlice)
        % pcSlice = pointCloud(pointsInSlice);
        Ring_X{i} = pointsInSlice(:,1);
        Ring_Y{i} = pointsInSlice(:,2);
        Ring_Z{i} = pointsInSlice(:,3);
        
        Ring{i} = pointsInSlice;
        % % Afficher ou sauvegarder la tranche
        % figure;
        % pcshow(pcSlice);
        % title(sprintf('Tranche %d: Z ∈ [%.2f, %.2f)', i, zLow, zHigh));
    end
end


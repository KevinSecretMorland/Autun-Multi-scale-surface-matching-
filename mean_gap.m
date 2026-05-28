function[average_distance] = mean_gap(Pt_Ring)

    % x = Pt_Ring(:,1);
    % y = Pt_Ring(:,2);
    % 2. Calcul des distances entre chaque point et ses plus proches voisins
    k = 2; % Le nombre de voisins les plus proches à considérer (le premier voisin est le point lui-même)
    [~, dist] = knnsearch(Pt_Ring, Pt_Ring, 'K', k);
    % Extraire la distance au plus proche voisin (ignorer la première colonne qui est la distance au point lui-même)
    nearest_neighbor_distances = dist(:, 2);
    % 3. Détection des valeurs aberrantes (outliers) basées sur la distance
    % Utilisation de l'écart interquartile (IQR)
    Q1 = prctile(nearest_neighbor_distances, 25); % Premier quartile
    Q3 = prctile(nearest_neighbor_distances, 75); % Troisième quartile
    IQR = Q3 - Q1; % Écart interquartile
    % Définir les seuils pour les valeurs aberrantes
    lower_bound = Q1 - 1.5 * IQR;
    upper_bound = Q3 + 1.5 * IQR;
    % Trouver les indices des points non aberrants
    inlier_indices = nearest_neighbor_distances >= lower_bound & nearest_neighbor_distances <= upper_bound;
    % Filtrer les points aberrants
    % filtered_points = Pt_Ring(inlier_indices, :);
    filtered_distances = nearest_neighbor_distances(inlier_indices);
    % 4. Calcul de la distance moyenne des points non aberrants
    average_distance = mean(filtered_distances);
    % Affichage de la distance moyenne
    % fprintf('La distance moyenne des points non aberrants est : %.4f\n', average_distance);
    % % 5. Affichage des points originaux et filtrés
    % figure;
    % scatter(P(:,1), P(:,2), 50, 'r', 'filled'); % Points originaux en rouge
    % hold on;
    % scatter(filtered_points(:,1), filtered_points(:,2), 50, 'b', 'filled'); % Points filtrés en bleu
    % title('Filtrage des valeurs aberrantes dans le nuage de points');
    % xlabel('X');
    % ylabel('Y');
    % legend('Points originaux', 'Points filtrés');
    % grid on;
    % axis equal;
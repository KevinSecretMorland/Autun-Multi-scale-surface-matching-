function dH_median = hausdorff_median(A, B)
    % HAUSDORFF_MEDIAN - Calcule la distance de Hausdorff médiane entre deux ensembles de points A et B
    %
    % Syntaxe :
    %     dH_median = hausdorff_median(A, B)
    %
    % Entrées :
    %     A - Matrice NxD des points (N points en D dimensions)
    %     B - Matrice MxD des points (M points en D dimensions)
    %
    % Sortie :
    %     dH_median - Distance de Hausdorff médiane

    % Vérifier que les matrices ont le même nombre de colonnes (dimension des points)
    if size(A, 2) ~= size(B, 2)
        error('Les deux ensembles de points doivent avoir le même nombre de dimensions.');
    end

    % Calcul des distances entre chaque point de A et chaque point de B
    dAB = pdist2(A, B);  % Distance de chaque point de A à chaque point de B
    dBA = pdist2(B, A);  % Distance de chaque point de B à chaque point de A

    % Calcul des distances minimales de chaque point de A vers B et de B vers A
    minDistAtoB = min(dAB, [], 2);  % Pour chaque point de A, distance au point le plus proche de B
    minDistBtoA = min(dBA, [], 2);  % Pour chaque point de B, distance au point le plus proche de A

    % Distance de Hausdorff médiane
    dH_median = max(median(minDistAtoB), median(minDistBtoA));
end
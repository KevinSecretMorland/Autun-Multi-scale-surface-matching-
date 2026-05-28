function [normals] = invert_normals (normals, edges_points)


% Boucle sur chaque arête complexe
for i = 1:length(edges_points)
    points = edges_points{i};  % Points définissant l'arête actuelle
    normal = normals(i, :);    % Normale associée
    
    % Calcul de la courbure locale pour déterminer la convexité ou concavité
    % Par exemple, en utilisant l'angle entre les segments successifs
    num_points = size(points, 1);
    curvature_signs = zeros(num_points-2, 1);  % Stockage des signes de courbure
    
    for j = 2:num_points-1
        % Vecteur avant (segment précédent)
        vec1 = points(j, :) - points(j-1, :);
        % Vecteur après (segment suivant)
        vec2 = points(j+1, :) - points(j, :);
        
        % Calcul de l'angle entre vec1 et vec2 (produit vectoriel 2D pour la courbure)
        cross_product = vec1(1)*vec2(2) - vec1(2)*vec2(1);
        curvature_signs(j-1) = sign(cross_product);
    end
    
    % Si la majorité des signes de courbure est négative, l'arête est concave
    % Si positive, elle est convexe
    if mean(curvature_signs) < 0
        % Arête concave, la normale doit pointer vers l'intérieur
        if dot(normal, mean(points)) > 0  % Ajustez la condition en fonction de votre repère
            normals(i, :) = -normals(i, :);  % Inverser la normale
        end
    else
        % Arête convexe, la normale doit pointer vers l'extérieur
        if dot(normal, mean(points)) < 0
            normals(i, :) = -normals(i, :);  % Inverser la normale
        end
    end
end
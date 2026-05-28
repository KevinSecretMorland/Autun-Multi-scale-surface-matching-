function[out] = find_pics(points, poly)

    % Nombre de points
    num_points = size(points, 1)-2;
    % Matrice pour stocker les résultats
    sym_points = []; % Points symétriques calculés
    out = []; % 'Creux' ou 'Pic'
    
    % Parcourir tous les triplets de points
    for i = 1:num_points
        % Points du triplet
        x1 = points(i, 1); y1 = points(i, 2);
        x2 = points(i+1, 1); y2 = points(i+1, 2);
        x3 = points(i+2, 1); y3 = points(i+2, 2);
        
        % Calcul de l'aire du triangle
        aire = abs(x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2)) / 2;
        
        % Longueur du côté [x1, y1] à [x3, y3]
        longueur_13 = sqrt((x3 - x1)^2 + (y3 - y1)^2);
        
        % Calcul de la hauteur relative au côté [x1, y1] à [x3, y3]
        hauteur = (2 * aire) / longueur_13;
        
        % Calcul du point symétrique de [x2, y2] par rapport au segment [x1, y1] à [x3, y3]
        AB = [x3 - x1, y3 - y1];
        AP = [x2 - x1, y2 - y1];
        proj_AB_AP = (dot(AP, AB) / dot(AB, AB)) * AB;
        sym_point = [x1, y1] + 2 * proj_AB_AP - AP;
        
        % Vérification si le point symétrique est à l'intérieur du polygone
        [x_in, y_in] = deal(sym_point(1), sym_point(2));
        is_inside = isinterior(poly, x_in, y_in);
        
        % Stocker les résultats
        sym_points = [sym_points; sym_point];
        if is_inside
            out(end+1) = hauteur * -1;
        else
            out(end+1) = hauteur;
        end
    end
end
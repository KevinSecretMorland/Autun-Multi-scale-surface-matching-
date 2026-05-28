function similarity = pourcentage_similarite_tolerance(vecteur1, vecteur2, tolerance)
    if nargin < 3
        tolerance = 1e-8; % Tolérance par défaut 1e-5
    end
    
    % Vérifier que les deux vecteurs ont la même longueur
    if length(vecteur1) ~= length(vecteur2)
        error('Les deux vecteurs doivent avoir la même longueur.');
    end
    
    % Calculer les différences entre éléments consécutifs pour chaque vecteur
    differences1 = diff(vecteur1);
    differences2 = -diff(vecteur2);
    
    % Comparer les différences avec tolérance
    similar_diff = abs(differences1 - differences2) <= tolerance;

    % Calculer le pourcentage de similarité
    similarity = (sum(similar_diff) / length(differences1)) * 100;
    disp(similarity)
end
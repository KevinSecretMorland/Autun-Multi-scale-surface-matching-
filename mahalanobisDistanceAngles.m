function d = mahalanobisDistanceAngles(angle1, angle2)
    % Calcul de la distance de Mahalanobis pour des données angulaires
    % theta1, theta2 : angles en radians
    % covarianceMatrix : matrice de covariance (sur [cos(theta), sin(theta)])
    % d : distance de Mahalanobis

    % Angles en radians
    theta1 = deg2rad(angle1); % 10°
    theta2 = deg2rad(angle2); % 350° (équivalent à -10°)
    
    % Matrice de covariance pour [cos(theta), sin(theta)]
    % Transformation en coordonnées trigonométriques
    % Transformation en coordonnées trigonométriques
    data1 = [cos(theta1)', sin(theta1)']; % Vecteur 1 transformé
    data2 = [cos(theta2)', sin(theta2)']; % Vecteur 2 transformé
    
    % Combinaison des données
    data = [data1; data2]; % Chaque ligne représente [cos(theta), sin(theta)]

    covMatrix = cov(data);

    % % Conversion des angles en coordonnées trigonométriques
    % v1 = [cos(theta1)', sin(theta1)'];
    % v2 = [cos(theta2)', sin(theta2)'];
    % 
    % % Vérification des dimensions de la matrice de covariance
    % if size(covMatrix, 1) ~= 2 || size(covMatrix, 2) ~= 2
    %     error('La matrice de covariance doit être 2x2 pour des données angulaires.');
    % end

     % Moyennes des deux ensembles
    mean1 = mean(data1, 1);
    mean2 = mean(data2, 1);
    
    % Calcul de la différence
    diff = mean1 - mean2;
    
    % Distance de Mahalanobis
    d = sqrt(diff * pinv(covMatrix) * diff');
end
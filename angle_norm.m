% function [theta_rad, theta_deg] = angle_norm(vec_norm1,vec_norm2)
% 
%     n1 = vec_norm1';
%     theta_rad = double.empty;
%     theta_deg = double.empty;
% 
%     for i = 1 : length(vec_norm2)
%     % Calculer le produit scalaire
%         n2 = vec_norm2(:,i)';
%         dot_product = dot(n1, n2);
% 
%         % Calculer les normes des vecteurs
%         norm_n1 = norm(n1);
%         norm_n2 = norm(n2);
% 
%         % Calculer le cosinus de l'angle
%         cos_theta = dot_product / (norm_n1 * norm_n2);
% 
%         % Assurer que le cosinus est dans l'intervalle [-1, 1] pour éviter des erreurs numériques
%         cos_theta = min(max(cos_theta, -1), 1);
% 
%         % Calculer l'angle en radians
%         theta_rad = [theta_rad,acos(cos_theta)];
% 
%         % Convertir l'angle en degrés (optionnel)
%         theta_deg = [theta_deg,rad2deg(theta_rad(i))];
% 
%         if(isnan(n1) | isnan(n2))
%             theta_deg(i) = nan;
%             theta_rad(i) = nan;
%         end
%     end
% end

function [theta_rad, theta_deg] = angle_norm(vec_norm1, vec_norm2)

    % Transposition de vec_norm1 pour faciliter les calculs matriciels
    n1 = vec_norm1';
    T = [-n1(2),n1(1)];
    % Calcul des produits scalaires pour toutes les colonnes de vec_norm2
    dot_products = sum(bsxfun(@times, n1, vec_norm2'), 2);
    dot_products_T = sum(bsxfun(@times, T, vec_norm2'), 2);
    dot_products_T = dot_products_T./abs(dot_products_T);
    % Calcul des normes des vecteurs
    norm_n1 = norm(n1);  % C'est un seul vecteur, donc une seule norme
    norms_n2 = sqrt(sum(vec_norm2.^2, 1));  % Normes de chaque colonne de vec_norm2

    % Calcul du cosinus des angles (vectorisé)
    cos_theta = dot_products ./ (norm_n1 * norms_n2');

    % Assurer que le cosinus est dans l'intervalle [-1, 1] pour éviter les erreurs numériques
    cos_theta = min(max(cos_theta, -1), 1);

    % Calcul des angles en radians (vectorisé)
    theta_rad = acos(cos_theta);
    
    % theta_rad(theta_rad > pi/2) = pi/2 - theta_rad(theta_rad > pi/2);
    % theta_rad(theta_rad > pi/2) = -(pi - theta_rad(theta_rad > pi/2));


    % Conversion en degrés (vectorisé)
    theta_deg = rad2deg(theta_rad);
    theta_deg = theta_deg.*dot_products_T;

    % Gestion des NaN : si un vecteur contient des NaN, on met NaN dans le résultat correspondant
    invalid_indices = isnan(n1) | any(isnan(vec_norm2), 1)';
    theta_rad(invalid_indices(:,1) == 1,:) = NaN;
    theta_deg(invalid_indices(:,1) == 1,:) = NaN;
end

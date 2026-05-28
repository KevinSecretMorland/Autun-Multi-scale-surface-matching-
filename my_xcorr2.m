function [C] = my_xcorr2(a, b, normalize, lag0)
    
    C = xcorr2(a,b);

% Si l'option de normalisation est activée
    if normalize
        % Calculer les normes des matrices
        norm_A = norm(a(:));  % Norme de la matrice A
        norm_B = norm(b(:));  % Norme de la matrice B
        
        % Normaliser la matrice de corrélation
        C = C / (norm_A * norm_B);
    end
    
    if lag0
        [mA, nA] = size(a);
        % [mB, nB] = size(b);
        % Les indices de la position de lag zéro
        lag0_row = mA;
        lag0_col = nA;
        % La valeur de la corrélation au lag 0
        C = C(lag0_row, lag0_col);
    end
end
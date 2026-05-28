function d_H = hausdorffDistance(A, B)
    % Calculer la distance de Hausdorff entre deux ensembles de points A et B

    % Nombre de points dans A et B
    nA = length(A);
    nB = length(B);
    
    % Calculer la distance minimale de chaque point de A à B
    d_AB = zeros(1, nA);
    for i = 1:nA
        % Trouver la distance euclidienne minimale de A(i) à chaque point dans B
        d_AB(i) = min(sqrt(sum((B - A(i)).^2, 2)));
    end
    
    % Calculer la distance minimale de chaque point de B à A
    d_BA = zeros(1, nB);
    for j = 1:nB
        % Trouver la distance euclidienne minimale de B(j) à chaque point dans A
        d_BA(j) = min(sqrt(sum((A - B(j)).^2, 2)));
    end
    
    % Distance de Hausdorff est le maximum des deux distances calculées
    d_H = max([max(d_AB), max(d_BA)]);
end